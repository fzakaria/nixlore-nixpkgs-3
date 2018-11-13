From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: builtins.toPath deprecated
Date: Tue, 13 Nov 2018 18:22:38 +0000
Message-ID: <50060.c438381944@nixpkgs.nixlore.dev>
In-Reply-To: <50060@nixpkgs.nixlore.dev>
References: <50060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50060#issuecomment-438381944
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your list looks a bit outdated.
This seems to be fixed by 6da6accd303be776bb4e958da52046da86f9cb5c .
```
git:(da65cfca024) # grep -r toPath .
./pkgs/development/r-modules/cran-packages.nix:  MC2toPath = derive2 { name="MC2toPath"; version="0.0.16"; sha256="0jdn9wpxavn2wrml907v23mfxr62wwjdh7487ihjj59g434ry7wh"; depends=[RNetCDF]; };
```
