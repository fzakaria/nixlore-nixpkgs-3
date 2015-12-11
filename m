From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: loadlocale.c LC_COLLATE error on Fedora 23
Date: Fri, 11 Dec 2015 11:49:38 +0000
Message-ID: <11631.c163920080@nixpkgs.nixlore.dev>
In-Reply-To: <11631@nixpkgs.nixlore.dev>
References: <11631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11631#issuecomment-163920080
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems these two are related:
https://github.com/NamelessRom/android_build/commit/2dd3a55e3b0a6973be3550f776d5f18450c081c0
https://code.google.com/p/android/issues/detail?id=195639

seems you have to change the flex usage or down/upgrade glibc eventually. just play a bit with the different versions.
