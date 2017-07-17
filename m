From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gqrx: 2.5.3 -> 2.6.1
Date: Mon, 17 Jul 2017 21:36:40 +0000
Message-ID: <24577.c315892375@nixpkgs.nixlore.dev>
In-Reply-To: <24577@nixpkgs.nixlore.dev>
References: <24577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24577#issuecomment-315892375
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel: Ok, found your https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-5/5.9/qtbase/library-paths.patch. So one way to make this work is to prepend ```PATH=${qtsvg}/bin``` :-)
