From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Future of package updaters in Nixpkgs
Date: Tue, 20 Nov 2018 13:43:15 +0000
Message-ID: <50665.c440277644@nixpkgs.nixlore.dev>
In-Reply-To: <50665@nixpkgs.nixlore.dev>
References: <50665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50665#issuecomment-440277644
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building, checking, and PRing features are attractive to me.  I still need custom version checker and updater because those packages I update consist with multiple variants; `firefox` have standard version and ESR version, each locale of `firefox-bin` have its own archive file, `flashplayer` have standard and debug variants for x86-64 and i686 architectures, and `adoptopenjdk` have HotSpot and OpenJ9 variants for various OSs and architectures.
