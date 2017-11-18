From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request for new package: haskell-ide-engine
Date: Sat, 18 Nov 2017 13:19:28 +0000
Message-ID: <31697.c345441881@nixpkgs.nixlore.dev>
In-Reply-To: <31697@nixpkgs.nixlore.dev>
References: <31697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31697#issuecomment-345441881
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not building on my unstable NixOS system:
```
$ nix-build default.nix -A haskell-ide-engine
[...]
Configuring brittany-0.8.0.3...
Setup: Encountered missing dependencies:
butcher >=1.1.0.0 && <1.2
checking for references to /tmp/nix-build-apply-refact-0.3.0.1.drv-0 in /nix/store/w9sr38x7m3bl5chij6j151dmlwnm0h2y-apply-refact-0.3.0.1...
builder for ‘/nix/store/jxb1653blsc1a161jkykyqj71xym5z8j-brittany-0.8.0.3.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/9jm643sv3xw1hfp1mkkzmfa31zypk1ry-hie-brittany-0.1.0.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/i4lr2z9hwfbc28lxzy825wrbind7p11m-haskell-ide-engine-0.1.0.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/i4lr2z9hwfbc28lxzy825wrbind7p11m-haskell-ide-engine-0.1.0.0.drv’ failed
```
