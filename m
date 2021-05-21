From: "cillynder" <cillynder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: flutter
Date: Fri, 21 May 2021 04:58:22 +0000
Message-ID: <36759.c845653388@nixpkgs.nixlore.dev>
In-Reply-To: <36759@nixpkgs.nixlore.dev>
References: <36759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36759#issuecomment-845653388
X-GitHub-Login: cillynder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@archseer Would you mind sharing how you compiled it? I'm also having difficulty getting `flutter doctor` to find the library headers (gtk, blkid, lzma). If I try to build it anyway (`flutter run`), it fails because `gtk-3.0/gdk/gdkx.h` can't find `X11/Xlib.h`...
