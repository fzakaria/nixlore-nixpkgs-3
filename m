From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Backport Qt 5.5 improvements to release-15.09
Date: Mon, 09 Nov 2015 17:03:48 +0000
Message-ID: <10918.c155125785@nixpkgs.nixlore.dev>
In-Reply-To: <10918@nixpkgs.nixlore.dev>
References: <10918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10918#issuecomment-155125785
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it's missing qtdeclarative. This works:

```
QML2_IMPORT_PATH=/nix/store/mvcib9a1dwyq8w7dma1pnpi53h7n3snx-qtdeclarative-5.5.0/lib/qt5/qml/ ./result/bin/qtcreator
```
