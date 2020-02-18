From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mint: 0.5.0 -> 0.7.1
Date: Tue, 18 Feb 2020 00:59:06 +0000
Message-ID: <80391.r360019220@nixpkgs.nixlore.dev>
In-Reply-To: <80391@nixpkgs.nixlore.dev>
References: <80391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80391#pullrequestreview-360019220
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`nixpkgs-review` doesn't pass
```
[0 built (1 failed)]
error: build of '/nix/store/w80af30mcg32a4lrbxykwr3kisb87nyc-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/80391
1 package failed to build:
mint
```
This bug is fixed in #80390 
```
impure path `/homeless-shelter/.cache/crystal/build-source-lib-baked_file_system-src-loader.cr/macro_run' used in link
collect2: error: ld returned 1 exit status
```
So this should work with Crystal 0.33.0
