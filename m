From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wine: wineStaging -> wine-staging, add wine-development, use full scheme for wine-stable
Date: Fri, 20 Apr 2018 10:31:44 +0000
Message-ID: <33596.c383055993@nixpkgs.nixlore.dev>
In-Reply-To: <33596@nixpkgs.nixlore.dev>
References: <33596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33596#issuecomment-383055993
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33596&attempt_id=ae550875-a1fe-4eaa-adc6-2977f0b4e4ca)

Attempted: wine

Partial log (click to expand)
```
/nix/store/ara9qihzrzn24mal0lhd2rx1y952c2az-wine-3.0/bin/regsvr32: interpreter directive changed from "/bin/sh" to "/nix/store/bqjqqq2fibhvfbz3gv3i6wbw0f9cv81d-bash-4.4-p19/bin/sh"
/nix/store/ara9qihzrzn24mal0lhd2rx1y952c2az-wine-3.0/bin/wineboot: interpreter directive changed from "/bin/sh" to "/nix/store/bqjqqq2fibhvfbz3gv3i6wbw0f9cv81d-bash-4.4-p19/bin/sh"
/nix/store/ara9qihzrzn24mal0lhd2rx1y952c2az-wine-3.0/bin/winecfg: interpreter directive changed from "/bin/sh" to "/nix/store/bqjqqq2fibhvfbz3gv3i6wbw0f9cv81d-bash-4.4-p19/bin/sh"
/nix/store/ara9qihzrzn24mal0lhd2rx1y952c2az-wine-3.0/bin/wineconsole: interpreter directive changed from "/bin/sh" to "/nix/store/bqjqqq2fibhvfbz3gv3i6wbw0f9cv81d-bash-4.4-p19/bin/sh"
/nix/store/ara9qihzrzn24mal0lhd2rx1y952c2az-wine-3.0/bin/winedbg: interpreter directive changed from "/bin/sh" to "/nix/store/bqjqqq2fibhvfbz3gv3i6wbw0f9cv81d-bash-4.4-p19/bin/sh"
/nix/store/ara9qihzrzn24mal0lhd2rx1y952c2az-wine-3.0/bin/winefile: interpreter directive changed from "/bin/sh" to "/nix/store/bqjqqq2fibhvfbz3gv3i6wbw0f9cv81d-bash-4.4-p19/bin/sh"
/nix/store/ara9qihzrzn24mal0lhd2rx1y952c2az-wine-3.0/bin/winemine: interpreter directive changed from "/bin/sh" to "/nix/store/bqjqqq2fibhvfbz3gv3i6wbw0f9cv81d-bash-4.4-p19/bin/sh"
/nix/store/ara9qihzrzn24mal0lhd2rx1y952c2az-wine-3.0/bin/winepath: interpreter directive changed from "/bin/sh" to "/nix/store/bqjqqq2fibhvfbz3gv3i6wbw0f9cv81d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/ara9qihzrzn24mal0lhd2rx1y952c2az-wine-3.0...
cannot find section .dynamic
```
