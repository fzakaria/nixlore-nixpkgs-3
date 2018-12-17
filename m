From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segfault in Setup when building Haskell packages
Date: Mon, 17 Dec 2018 19:58:04 +0000
Message-ID: <52439.c447978055@nixpkgs.nixlore.dev>
In-Reply-To: <52439@nixpkgs.nixlore.dev>
References: <52439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52439#issuecomment-447978055
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build 20 times, 2 successes and 18 failures:
```
nix-store --delete /nix/store/18cx4f0q70z46wgz7nyz9a073m05hpk4-site-0.0.0 && time nix-build --no-link```
