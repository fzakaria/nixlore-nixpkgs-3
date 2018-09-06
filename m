From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-cabal-hashes: update snapshot to Hackage at 2018-09-04T11:59:40Z
Date: Thu, 06 Sep 2018 15:49:16 +0000
Message-ID: <46043.c419145159@nixpkgs.nixlore.dev>
In-Reply-To: <46043@nixpkgs.nixlore.dev>
References: <46043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46043#issuecomment-419145159
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I tested the change using:
```
$ nix-build --no-out-link -E 'with (import ./. {}); haskellPackages.callHackage "hsdns" "1.7.1" {}'
```
