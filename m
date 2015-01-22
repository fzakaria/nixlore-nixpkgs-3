From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Haskell NG] GHC 7.10 rc not in nixpkgs
Date: Thu, 22 Jan 2015 16:41:35 +0000
Message-ID: <5901.c71051435@nixpkgs.nixlore.dev>
In-Reply-To: <5901@nixpkgs.nixlore.dev>
References: <5901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5901#issuecomment-71051435
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC 7.10.1-rc-1 was added in 134d1a80c6a9dbdfb34c01dfb6850b254872994e:
```
$ nix-build --no-out-link '<nixpkgs>' -A haskell-ng.compiler.ghc7101
/nix/store/3iz6dxsamn2srkxrakrkj8775d7y3snh-ghc-7.10.0.20141222

$ nix-build --no-out-link '<nixpkgs>' -A haskell-ng.packages.ghc7101.ghc
/nix/store/3iz6dxsamn2srkxrakrkj8775d7y3snh-ghc-7.10.0.20141222
```
The HEAD expression now refers to 7.11.x.
