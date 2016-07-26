From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt55.fcitx-qt5 don't build qt5 plugin folder
Date: Tue, 26 Jul 2016 00:42:22 +0000
Message-ID: <17252.c235129577@nixpkgs.nixlore.dev>
In-Reply-To: <17252@nixpkgs.nixlore.dev>
References: <17252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17252#issuecomment-235129577
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `CMAKE_INSTALL_QTPLUGINDIR` in `platforminputcontext/CMakeLists.txt` get wrongly expanded during the `configurePhase` only in `qt55` case.
