
import Foundation

class HomeViewModel {

    private(set) var hairstyles: [HairstyleModel] = []

    init() {
        loadHairstyles()
    }

    func loadHairstyles() {
        hairstyles = [
            HairstyleModel(id: 1, name: "Aviator Style", price: 267.20, imageName: "hair1", model3DName: "hair_1"),
            HairstyleModel(id: 2, name: "Classic Cut", price: 120.10, imageName: "hair2", model3DName: "hair_2"),
            HairstyleModel(id: 3, name: "Modern Fade", price: 150.00, imageName: "hair3", model3DName: "hair_3")
        ]
    }
}
