//
//  ContentView.swift
//  weatherapp
//
//  Created by Rishabh Parsediya on 14/11/25.
//

import SwiftUI

struct ActionButton: View {
    var systemName: String = "arrow.circle.right"
    var size: CGFloat = 44
    var circleColor: Color = .blue
    var iconColor: Color = .white
    var shadowRadius: CGFloat = 4
    var action: () -> Void = {}

    var body: some View {
        Button(action: action) {
            Image(systemName: systemName)
                .font(.system(size: size * 0.42, weight: .semibold))
                .foregroundColor(iconColor)
                .frame(width: size, height: size)
                .background(circleColor)
                .clipShape(Circle())
        }
        .buttonStyle(PlainButtonStyle())
        .contentShape(Circle())
    }
}

struct ContentView: View {
    @State private var city: String = ""
    @State private var temparature: String = "16°"
    
    var body: some View {
        ZStack {
            Image("weather")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
            
            
            VStack(alignment: .leading) {
                HStack(alignment: .firstTextBaseline){
                    HStack(alignment: .firstTextBaseline) {
                        Text("\(temparature)")
                            .font(.system(size: 56, weight: .bold, design: .default))
                            .foregroundColor(.white)
                            .shadow(radius: 3)
                        Text("C")
                            .font(.subheadline)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .shadow(radius: 3)
                    }
                    
                    
                    Text("Gwalior")
                        .font(.system(size: 48, weight: .bold, design: .rounded))
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .shadow(radius: 3)
                    
//                    Spacer()
//                                                        
//                    Image(systemName: "sun.max.fill")
//                        .resizable()
//                        .frame(width: 40, height: 40)
//                        .foregroundColor(.yellow)
//                        .clipShape(Circle())
//                        .shadow(radius: 5)
                }
                .padding(.horizontal,20)
                .frame(maxWidth: 400)
                
                VStack(alignment: .leading, spacing: 12) {
                    
                    HStack{
                        Image(systemName: "cloud")
                            .foregroundColor(.white)
                            .frame(minWidth: 20)
                        Text("It's foggy")
                            .font(.subheadline)
                            .foregroundColor(.white)
                            .shadow(radius: 3)
                    }
                    .padding(.leading)
                    HStack{
                        Image(systemName: "thermometer")
                            .foregroundColor(.white)
                            .frame(minWidth: 20)
                        Text("Real Feel")
                            .font(.subheadline)
                            .foregroundColor(.white)
                            .shadow(radius: 3)
                    }
                    .padding(.leading)
                    HStack{
                        Image(systemName: "wind")
                            .foregroundColor(.white)
                            .frame(minWidth: 20)
                        Text("Wind")
                            .font(.subheadline)
                            .foregroundColor(.white)
                            .frame(minWidth: 20)
                            .shadow(radius: 3)
                    }
                    .padding(.leading)
                    HStack{
                        Image(systemName: "humidity")
                            .foregroundColor(.white)
                            .frame(minWidth: 20)
                        Text("UV")
                            .font(.subheadline)
                            .foregroundColor(.white)
                            .shadow(radius: 3)
                    }
                    .padding(.leading)
                }
                .padding(.horizontal)
                
                VStack(alignment: .center) {
                    HStack {
                        Text("Event Calendar")
                            .font(.title2.bold())
                            .padding(.leading)
                            .foregroundColor(.white)

                        ActionButton(systemName: "plus", size: 32, circleColor: .yellow,
                            iconColor: .black
                        ) {
                            print("Tapped")
                        }

                        Spacer()
                    }
                    .frame(maxWidth: 400)
                                    
                    TwoWeekCalendarView()
                        .padding(0)
                        .frame(maxWidth: 380)
                    
                    HStack(alignment: .top, spacing: 16) {
                        VStack {
                            Image("map")
                                .resizable()
                                .scaledToFill()
                                .frame(maxWidth: 200, minHeight: 250)
                                .clipped()
                                .shadow(radius: 5)
                                .cornerRadius(16)
                        }
                        
                        VStack(spacing: 12) {
                            VStack(alignment: .leading){
                                HStack{
                                    Text(temparature)
                                        .font(.title.bold())
                                        .foregroundStyle(.white)
                                    Spacer()
                                    ActionButton(systemName: "arrow.up.right", size: 36, circleColor: .orange) {
                                            print("Tapped")
                                        }
                                }
                                .frame(maxWidth: .infinity)
                                Spacer()
                                Text("Look around the world")
                                    .font(.caption)
                                    .foregroundStyle(.white)
                                    
                            }
                            .padding()
                            .background(Color.black)
                            .cornerRadius(16)
                            
                            
                            VStack(alignment: .leading){
                                HStack{
                                    Text(temparature)
                                        .font(.title.bold())
                                        .foregroundStyle(.white)
                                    Spacer()
                                    ActionButton(systemName: "arrow.up.right", size: 36, circleColor: .orange) {
                                            print("Tapped")
                                        }
                                }
                                .frame(maxWidth: .infinity)
                                Spacer()
                                Text("Look around the world")
                                    .font(.caption)
                                    .foregroundStyle(.white)
                                    
                            }
                            .padding()
                            .background(Color.black)
                            .cornerRadius(16)
                        }
                    }
                    .frame(maxWidth: 380)
                   
                }
                .padding()

                Spacer()
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
