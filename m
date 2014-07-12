From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Update default Haskell compiler to GHC 7.8.3 (and other stuff)
Date: Sat, 12 Jul 2014 05:58:05 +0000
Message-ID: <3232.c48803419@nixpkgs.nixlore.dev>
In-Reply-To: <3232@nixpkgs.nixlore.dev>
References: <3232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3232#issuecomment-48803419
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this explains part of the problem:

```
hermes:~/Projects/nixpkgs $ load-env-ghc783
env-ghc783 loaded

ghc783:[johnw@hermes:~/Projects/nixpkgs]$ which ghc
/nix/store/bqkk2bg6hi35m7334xvbzjpw1h5ha0n8-ghc-7.8.3-wrapper/bin/ghc

ghc783:[johnw@hermes:~/Projects/nixpkgs]$ ghc --version
The Glorious Glasgow Haskell Compilation System, version 7.8.2
```
