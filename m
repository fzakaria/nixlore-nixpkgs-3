From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: recent kernel fails to build
Date: Tue, 27 Feb 2018 16:47:14 +0000
Message-ID: <35849.c368944561@nixpkgs.nixlore.dev>
In-Reply-To: <35849@nixpkgs.nixlore.dev>
References: <35849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35849#issuecomment-368944561
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs.linuxPackages_latest.kernel` builds fine for me, and it doesn't appear to be the issue you're seeing.

I can't speak for `pkgs.linuxPackages_latest.ena` (where your build fails, which I can reproduce).
