From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bump: pythonPackages.simanneal, fastjet, herwig
Date: Wed, 21 Nov 2018 22:11:42 +0000
Message-ID: <49573.c440826275@nixpkgs.nixlore.dev>
In-Reply-To: <49573@nixpkgs.nixlore.dev>
References: <49573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49573#issuecomment-440826275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49573&attempt_id=343eecd2-8b6e-4f8f-89db-d847be78fe16)

Attempted: python2Packages.simanneal, python3Packages.simanneal, fastjet, herwig

Partial log (click to expand)
```
Making all in Builtin
make[3]: Entering directory '/build/Herwig-7.1.4/MatrixElement/Matchbox/Builtin'
Making all in Amplitudes
make[4]: Entering directory '/build/Herwig-7.1.4/MatrixElement/Matchbox/Builtin/Amplitudes'
Concatenating .cc files into Amplitudes__all.cc
make  all-am
make[5]: Entering directory '/build/Herwig-7.1.4/MatrixElement/Matchbox/Builtin/Amplitudes'
  CXX      Amplitudes__all.lo
building of '/nix/store/v3w08dzxyw64wxkwp3l7fx0syrn5n9rd-herwig-7.1.4.drv' timed out after 3600 seconds
error: build of '/nix/store/v3w08dzxyw64wxkwp3l7fx0syrn5n9rd-herwig-7.1.4.drv' failed
```
