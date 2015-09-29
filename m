From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qt5 multimediawidgets not working properly
Date: Tue, 29 Sep 2015 19:46:20 +0000
Message-ID: <10138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10138
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building/running the Qt Camera Example[1] on NixOS. The camera capture + video display part does not work; camera widget area is all gray, no video, even when the other widgets indicate things are "running". It works in Ubuntu (apt-get ...). That is a strong indicator that something is wrong on the nix packaging side.

To reproduce, you must be on quite recent master branch (or release-15.09), specifically you need the "qt5.multimedia: fix gstreamer support." commit, or else you will not even as far as this issue :-)

[1] http://doc.qt.io/qt-5/qtmultimediawidgets-camera-example.html

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10138
