From: "orivej-nixos" <orivej-nixos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: seafile-client 6.1.8 fails to build
Date: Thu, 05 Jul 2018 05:27:38 +0000
Message-ID: <42772.c402610001@nixpkgs.nixlore.dev>
In-Reply-To: <42772@nixpkgs.nixlore.dev>
References: <42772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42772#issuecomment-402610001
X-GitHub-Login: orivej-nixos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With Qt 5.11.1, the `QT5_USE_MODULES` error is gone, but the current version is still incompatible with Qt 5.11.x:
```
In file included from src/ui/private-share-dialog.cpp:12:0:
src/ui/private-share-dialog.h:117:36: error: invalid use of incomplete type 'class QHeaderView'
 class SharedItemsHeadView : public QHeaderView
```
