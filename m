From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arx-libertatis: 2019-02-16 -> 2019-07-22
Date: Wed, 16 Oct 2019 12:13:01 +0000
Message-ID: <67806.c542670154@nixpkgs.nixlore.dev>
In-Reply-To: <67806@nixpkgs.nixlore.dev>
References: <67806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67806#issuecomment-542670154
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We shouldn't make any references to qt5, and instead use libsForQt5.callPackage in all-packages.nix and use qt's specific deriver mkDerivation. See latest qt documentation.

I read the documentation but this is not a Qt application or library.
The Qt dependency is even optional so it doesn't make sense to use a specialized callPackage, imho.
