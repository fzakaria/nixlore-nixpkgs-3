From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt5: 5.12.7 -> 5.14.2
Date: Mon, 06 Apr 2020 23:43:56 +0000
Message-ID: <84232.c610093034@nixpkgs.nixlore.dev>
In-Reply-To: <84232@nixpkgs.nixlore.dev>
References: <84232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84232#issuecomment-610093034
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been working on the Plasma 5 NixOS test. I had to update KDE frameworks, plasma5, quassel and grandlee so far to make them build with the new Qt.

Update: Plasma builds and starts fine now, but some of the patches will have to be re-done properly since wallpapers and some shared libraries are not detected properly. Take a look at https://github.com/petabyteboy/nixpkgs/commits/feature/plasma-5-18
