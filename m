From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soapyhackrf: 0.3.2 -> 0.3.3
Date: Thu, 17 May 2018 11:18:57 +0000
Message-ID: <40643.c389832479@nixpkgs.nixlore.dev>
In-Reply-To: <40643@nixpkgs.nixlore.dev>
References: <40643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40643#issuecomment-389832479
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40643&attempt_id=6ec89779-4dc1-4af7-8d57-1219845e6320)

Attempted: soapyhackrf

Partial log (click to expand)
```
checking for acosl... yes
checking for acoshf... yes
checking for acosh... yes
building of '/nix/store/ik5ndd18iwq6g8bb97s035liaw188r36-gfortran-7.3.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/9qqxyydncd109mwlr3i43lr564z37ysk-gfortran-wrapper-7.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2327nfjq44klykfhl5lp1zhm4lcks23p-openblas-0.2.20.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/prpqvaqnign17dgyh7vpimv4gz9x9qh9-python3.6-numpy-1.14.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/082wmyz8iyikz8qs6wjm01zq89fpc745-soapysdr-0.6.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bf8jf07f7v3slmkw5zgjj7p8pdbl62ip-soapyhackrf-0.3.3.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/bf8jf07f7v3slmkw5zgjj7p8pdbl62ip-soapyhackrf-0.3.3.drv' failed
```
