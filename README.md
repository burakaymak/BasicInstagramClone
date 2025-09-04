# 📸 Basic Instagram Clone

**Basic Instagram Clone**, Firebase altyapısını kullanarak geliştirilmiş basit bir Instagram klonudur.  
Kullanıcılar hesap oluşturabilir, giriş yapabilir, fotoğraf yükleyebilir, gönderi paylaşabilir ve gönderilere like bırakabilirler.  
Proje; **Firebase Authentication, Firestore Database, Firebase Storage ve SDWebImage** gibi teknolojilerin entegrasyonunu göstermektedir.  

---

## ✨ Özellikler
- 👤 **Kullanıcı yönetimi**
  - Firebase Authentication ile email & şifre tabanlı kayıt ve giriş  
  - Logout işlemleri  

- 📰 **Feed (Ana Sayfa)**
  - Firestore’dan canlı veri dinleme (`addSnapshotListener`)  
  - Gönderiler tarih sırasına göre (descending) sıralanır  
  - Kullanıcı emaili, yorum, görsel ve like bilgileri listelenir  

- ❤️ **Like sistemi**
  - Kullanıcılar başkalarının gönderilerini likelayabilir / unlike yapabilir  
  - Like bilgisi Firestore’a anında kaydedilir  
  - Kullanıcı kendi postunu like edemez  

- 📷 **Gönderi paylaşma**
  - Fotoğraf seçim (UIImagePickerController)  
  - Firebase Storage’a görsel yükleme  
  - Firestore’a: `imageUrl`, `postedBy`, `postComment`, `date`, `likes` bilgileri kayıt edilir  

- ⚡ **Gerçek zamanlı güncellemeler**
  - Firestore snapshot listener sayesinde postlar ve like sayıları anlık güncellenir  

---

## 🧩 Uygulama Akışı
1. Kullanıcı giriş yapar veya kayıt olur (`Auth.auth().signIn` / `Auth.auth().createUser`).  
2. Başarılı giriş sonrası kullanıcı **FeedViewController**’a yönlendirilir.  
3. Firestore’daki `Posts` koleksiyonu dinlenerek postlar tabloya (`UITableView`) yüklenir.  
4. Yeni gönderi paylaşmak için kullanıcı **UploadViewController** üzerinden görsel seçer ve paylaşır.  
5. Paylaşılan post Firestore ve Storage’da saklanır, feed’de anında görünür.  
6. Kullanıcı dilerse gönderilere like bırakabilir.  
7. **SettingsViewController** üzerinden kullanıcı çıkış yapabilir.  

---

## 🛠 Kullanılan Teknolojiler
- **UIKit** → Arayüz ve kullanıcı etkileşimi  
- **Firebase Authentication** → Kullanıcı giriş/çıkış işlemleri  
- **Firebase Firestore** → Postların, like’ların ve yorumların tutulduğu NoSQL veritabanı  
- **Firebase Storage** → Görsellerin saklanması  
- **SDWebImage** → URL’den görselleri asenkron olarak yükleme ve cache’leme  
- **Auto Layout & Storyboard** → iOS arayüz düzeni  

---

## 🔎 Teknik Detaylar & Best Practices
- **Asenkron işlemler**:  
  - API (Firebase) çağrıları arka planda gerçekleşiyor  
  - UI güncellemeleri `DispatchQueue.main.async` ile ana thread üzerinde yapılıyor  

- **Veri yönetimi**:  
  - Firestore `addSnapshotListener` ile dinleniyor → veri değişiklikleri feed’de anında güncelleniyor  
  - Like sistemi `setData(merge: true)` ile güncel değer üzerine yazılıyor  

- **Görsel yükleme**:  
  - Fotoğraflar `jpegData(compressionQuality: 0.5)` ile sıkıştırılıyor  
  - UUID ile unique dosya adı veriliyor → çakışma önleniyor  

- **Error Handling**:  
  - Kullanıcı hataları ve Firebase hataları `UIAlertController` ile kullanıcıya bildiriliyor  
  - Giriş/kayıt sırasında `localizedDescription` hata mesajları gösteriliyor  

- **Kod organizasyonu**:  
  - Tüm alert fonksiyonları `makeAlert()` ile tek bir yerde toplandı (tekrar eden kod azaltıldı)  
  - Custom cell (`FeedCell`) içinde like işlemleri yönetiliyor  


