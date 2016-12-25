From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jekyll build fails on Darwin on latest master
Date: Sun, 25 Dec 2016 03:15:37 +0000
Message-ID: <11741.c269108513@nixpkgs.nixlore.dev>
In-Reply-To: <11741@nixpkgs.nixlore.dev>
References: <11741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11741#issuecomment-269108513
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this problem is solved, just tried `nix-build -A jekyll` on 501e485e75eae8f300210eac7a90ca3730f82951 and it did succeed after fetching the binaries from the cache on my darwin box.
