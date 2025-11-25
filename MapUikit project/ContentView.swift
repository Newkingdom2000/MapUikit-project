//
//  ContentView.swift
//  MapUikit project
//
//  Created by Jose A. Zuniga Garcia on 11/24/25.
//

import SwiftUI
import MapKit

struct ContentView: View {
    
    let itec = CLLocationCoordinate2D(
        latitude: 25.901700,
        longitude: -97.510898)
    
    let tsc = CLLocationCoordinate2D(
        latitude: 25.891461,
        longitude: -97.493022)
    
    let lighthouse = CLLocationCoordinate2D(
        latitude: 26.077800,
        longitude: -97.207500)
    
    let spacex = CLLocationCoordinate2D(
        latitude: 25.997232,
        longitude: -97.155769)
    
    let tower = CLLocationCoordinate2D(
        latitude: 29.418984,
        longitude: -98.483512)
    
    let washington = CLLocationCoordinate2D(
        latitude: 38.889466,
        longitude: -77.035235)
    
    let statue = CLLocationCoordinate2D(
        latitude: 40.689202,
        longitude: -74.044543)
    
    @State var camera: MapCameraPosition = .automatic
    
    var body: some View {
        Map(position: $camera) {
            
            Marker("Itec", systemImage: "pin" ,coordinate: itec)
                .tint(.red)
            
            Marker("TSC", systemImage: "scorpion" ,coordinate: tsc)
                .tint(.brown)
            
            Marker("Lighthouse", systemImage: "lighthouse" ,coordinate: lighthouse)
                .tint(.blue)
            
            Marker("SpaceX", systemImage: "spaceship" ,coordinate: spacex)
                .tint(.black)
            
            Marker("Tower of Americas", systemImage: "tower" ,coordinate: tower)
                .tint(.orange)
            
            Marker("Washington Memorial", systemImage: "monument" ,coordinate: washington)
                .tint(.purple)
            
            Marker("Statue of Liberty", systemImage: "statue" ,coordinate: statue)
                .tint(.gray)
        }
        .safeAreaInset(edge: .bottom) {
            HStack {
                Spacer()
                Button {
                    // Center on ToA
                    camera = .region(
                        MKCoordinateRegion(center: tower,
                            latitudinalMeters: 200,
                            longitudinalMeters: 200))
                } label: {
                    Text("ToA")
                }
                Button {
                    // Center on statue of liberty
                    camera = .region(
                        MKCoordinateRegion(center: statue,
                            latitudinalMeters: 200,
                            longitudinalMeters: 200))
                } label: {
                    Text("Statue of Liberty")
                }
                Button {
                    // Center on spacex
                    camera = .region(
                        MKCoordinateRegion(center: spacex,
                            latitudinalMeters: 200,
                            longitudinalMeters: 200))
                } label: {
                    Text("SpaceX")
                }
                Button {
                    // Center on ITEC
                    camera = .region(
                        MKCoordinateRegion(center: itec,
                            latitudinalMeters: 200,
                            longitudinalMeters: 200))
                } label: {
                    Text("ITEC")
                }
                Button {
                    // Center on tsc
                    camera = .region(
                        MKCoordinateRegion(center: tsc,
                            latitudinalMeters: 200,
                            longitudinalMeters: 200))
                } label: {
                    Text("TSC")
                }
                Button {
                    // Center on lighthouse
                    camera = .region(
                        MKCoordinateRegion(center: lighthouse,
                            latitudinalMeters: 200,
                            longitudinalMeters: 200))
                } label: {
                    Text("LightHouse")
                }
                Button {
                    // Center on washington memorial
                    camera = .region(
                        MKCoordinateRegion(center: washington,
                            latitudinalMeters: 200,
                            longitudinalMeters: 200))
                } label: {
                    Text("Memorial")
                }
            }
            .background(.thinMaterial)
        }
        .mapStyle(.imagery)
    }
}
#Preview {
    ContentView()
}

