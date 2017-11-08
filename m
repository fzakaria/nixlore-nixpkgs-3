From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MinGW-W64 cross-compilation bug roundup
Date: Wed, 08 Nov 2017 19:54:29 +0000
Message-ID: <24984.c342939509@nixpkgs.nixlore.dev>
In-Reply-To: <24984@nixpkgs.nixlore.dev>
References: <24984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24984#issuecomment-342939509
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming we can speed up reviewing enough that less-effiencient development in parallel working, lets get everything in https://github.com/NixOS/nixpkgs/pull/30882 merged first, then all the non-mingw cross tests (https://hydra.nixos.org/jobset/nixpkgs/cross-trunk) should be passing. Then it will be easier to go after mingw stuff in isolation.
