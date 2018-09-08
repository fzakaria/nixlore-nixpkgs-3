From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix fails to cross-compile for armv7 due to it using cross-compiled perl during the build
Date: Sat, 08 Sep 2018 21:06:35 +0000
Message-ID: <34273.c419672810@nixpkgs.nixlore.dev>
In-Reply-To: <34273@nixpkgs.nixlore.dev>
References: <34273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34273#issuecomment-419672810
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now builds just fine with
```
nix-build -A pkgsCross.armv7l-hf-multiplatform.nix
```
