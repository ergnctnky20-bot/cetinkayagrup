from flask import Flask, render_template

app = Flask(__name__)

# Ana sayfa rotası
@app.route('/')
def home():
    # Bu komut çetinkaya.html dosyasını ekrana getirir
    return render_template('çetinkaya.html')

if __name__ == '__main__':
    # Uygulamayı başlatıyoruz
    # debug=True sayesinde bir hata yaparsan terminalde görürsün
    app.run(debug=True, port=5000)