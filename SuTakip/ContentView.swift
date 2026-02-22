//
//  ContentView.swift
//  SuTakip
//
//  Created by Mert Deligöz on 22.02.2026.
//

import SwiftUI

struct ContentView: View {
    // 1. Değişkenlerimiz
    @State private var icilenSu: Int = 0
    let gunlukHedef: Int = 2000
    let bardakMiktari: Int = 250

    var body: some View {
        // ZStack: Öğeleri ekranın derinliğine doğru üst üste koymamızı sağlar (Arka plan için)
        ZStack {
            // 2. Arka Plan Renk Geçişi (Gradient)
            LinearGradient(gradient: Gradient(colors: [Color.blue.opacity(0.1), Color.white]), startPoint: .top, endPoint: .bottom)
                .edgesIgnoringSafeArea(.all) // Rengin tüm ekrana (saat/pil kısmına kadar) yayılmasını sağlar

            VStack(spacing: 40) {
                
                // 3. Üst Kısım: Başlık ve Sıfırla Butonu
                HStack {
                    Text("Su Takibi")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.blue)
                    
                    Spacer() // Başlık ile butonu iki ayrı uca iter
                    
                    // Sıfırla Butonu
                    Button(action: {
                        withAnimation { // Sıfırlama işlemini animasyonlu yapar
                            icilenSu = 0
                        }
                    }) {
                        Image(systemName: "arrow.counterclockwise.circle.fill")
                            .font(.largeTitle)
                            .foregroundColor(.red)
                    }
                }
                .padding(.horizontal, 30)
                .padding(.top, 20)

                // 4. Dairesel İlerleme Halkası
                ZStack {
                    // Soluk arka plan halkası
                    Circle()
                        .stroke(lineWidth: 25)
                        .opacity(0.2)
                        .foregroundColor(.blue)
                    
                    // Doldukça ilerleyen renkli halka
                    Circle()
                        // trim: Dairenin yüzde kaçının çizileceğini belirler
                        .trim(from: 0.0, to: CGFloat(min(Double(icilenSu) / Double(gunlukHedef), 1.0)))
                        .stroke(style: StrokeStyle(lineWidth: 25, lineCap: .round, lineJoin: .round))
                        .foregroundColor(.blue)
                        .rotationEffect(Angle(degrees: 270.0)) // Dairenin saat 12 yönünden başlamasını sağlar
                        .animation(.spring(response: 0.6, dampingFraction: 0.7), value: icilenSu) // Yaylanma animasyonu

                    // Halkanın içindeki yazılar
                    VStack {
                        Text("\(icilenSu)")
                            .font(.system(size: 55, weight: .bold, design: .rounded))
                            .foregroundColor(.blue)
                        Text("/ \(gunlukHedef) ml")
                            .font(.title2)
                            .foregroundColor(.gray)
                    }
                }
                .frame(width: 260, height: 260)
                .padding(20)

                // 5. Şık Su Ekleme Butonu
                Button(action: {
                    withAnimation { // Su eklerken de animasyon olsun
                        if icilenSu < gunlukHedef {
                            icilenSu += bardakMiktari
                        }
                    }
                }) {
                    HStack {
                        Image(systemName: "drop.fill")
                        Text("Su İçtim (\(bardakMiktari) ml)")
                    }
                    .font(.title2)
                    .fontWeight(.bold)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(icilenSu >= gunlukHedef ? Color.green : Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(20)
                    .shadow(color: .blue.opacity(0.4), radius: 10, x: 0, y: 5) // Butona şık bir gölge ekler
                    .padding(.horizontal, 40)
                }
                .disabled(icilenSu >= gunlukHedef)

                // 6. Tebrik Mesajı
                if icilenSu >= gunlukHedef {
                    Text("Tebrikler! Günlük hedefine ulaştın. 🎉")
                        .font(.headline)
                        .foregroundColor(.green)
                        .transition(.scale) // Ekrana gelirken büyüme efekti
                }
                
                Spacer() // İçerikleri yukarı doğru iter, altta boşluk bırakır
            }
        }
    }
}

#Preview {
    ContentView()
}
