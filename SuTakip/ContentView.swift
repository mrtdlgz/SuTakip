//
//  ContentView.swift
//  SuTakip
//
//  Created by Mert Deligöz on 22.02.2026.
//

import SwiftUI

struct ContentView: View {
    // 1. Değişkenler (Uygulamanın Hafızası)
    // @State: Bu değişken değiştiğinde ekranın kendini otomatik güncellemesini sağlar.
    @State private var icilenSu: Int = 0
    let gunlukHedef: Int = 2000 // Mililitre cinsinden günlük hedefimiz
    let bardakMiktari: Int = 250 // Her butona bastığımızda eklenecek su miktarı

    var body: some View {
        // 2. Ekran Tasarımı (VStack: Öğeleri dikey olarak alt alta dizer)
        VStack(spacing: 40) {
            
            // Başlık
            Text("Günlük Su Takibi")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(.blue)

            // 3. İlerleme Çubuğu ve Bilgi Metni
            VStack(spacing: 15) {
                // İlerleme Çubuğu
                ProgressView(value: Double(icilenSu), total: Double(gunlukHedef))
                    .progressViewStyle(LinearProgressViewStyle(tint: .blue))
                    .scaleEffect(x: 1, y: 3, anchor: .center) // Çubuğu biraz kalınlaştırıyoruz
                    .padding(.horizontal, 40)
                
                // Kaç ml içildiğini gösteren metin
                Text("\(icilenSu) ml / \(gunlukHedef) ml")
                    .font(.headline)
                    .foregroundColor(.gray)
            }

            // 4. Su Ekleme Butonu
            Button(action: {
                // Butona tıklandığında ne olacağı (Action)
                if icilenSu < gunlukHedef {
                    icilenSu += bardakMiktari // İçilen suya bir bardak ekle
                }
            }) {
                // Butonun dış görünüşü (Label)
                HStack { // Öğeleri yan yana dizer (İkon ve Metin)
                    Image(systemName: "drop.fill") // Apple'ın hazır su damlası ikonu
                    Text("Bir Bardak Ekle (\(bardakMiktari) ml)")
                }
                .font(.title3)
                .fontWeight(.semibold)
                .padding()
                .frame(maxWidth: .infinity) // Butonu ekrana yayar
                .background(icilenSu >= gunlukHedef ? Color.green : Color.blue) // Hedefe ulaşınca yeşil yap
                .foregroundColor(.white)
                .cornerRadius(15) // Köşeleri yuvarlatır
                .padding(.horizontal, 40)
            }
            .disabled(icilenSu >= gunlukHedef) // Hedefe ulaşılınca butona tıklanmayı engeller

            // 5. Tebrik Mesajı (Sadece hedefe ulaşıldığında görünür)
            if icilenSu >= gunlukHedef {
                Text("Tebrikler! Günlük hedefine ulaştın. 🎉")
                    .font(.headline)
                    .foregroundColor(.green)
                    .padding(.top, 20)
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
