From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ghc prebuilt: Add 7.8.4, 7.10.3 and 8.2.1, and make consistent style
Date: Sun, 31 Dec 2017 18:51:33 +0000
Message-ID: <29688.c354618924@nixpkgs.nixlore.dev>
In-Reply-To: <29688@nixpkgs.nixlore.dev>
References: <29688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29688#issuecomment-354618924
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar Is there a reason that `ghc821Binary` isn't used to bootstrap `ghc822` in 695a026f5fb5d71593ba5b6bb7b8f91e2e6a3f53, rather than `ghc7103Binary`?

Unfortunately, because `ghc7103Binary` doesn't support `aarch64-linux`, I believe this means we still can't build Haskell packages for `aarch64-linux` out of the box.
