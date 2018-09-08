From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: remove darwin-specific derivations
Date: Sat, 08 Sep 2018 03:35:26 +0000
Message-ID: <45635.c419609517@nixpkgs.nixlore.dev>
In-Reply-To: <45635@nixpkgs.nixlore.dev>
References: <45635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45635#issuecomment-419609517
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45635&attempt_id=eac330b4-0659-43b7-895f-a37215ed2040)

Attempted: mesa

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/78r9z9m92lmm1wfrizqcy59lxnmls7fr-mesa-noglu-18.1.7-drivers/lib
patching script interpreter paths in /nix/store/78r9z9m92lmm1wfrizqcy59lxnmls7fr-mesa-noglu-18.1.7-drivers
checking for references to /build in /nix/store/78r9z9m92lmm1wfrizqcy59lxnmls7fr-mesa-noglu-18.1.7-drivers...
shrinking RPATHs of ELF executables and libraries in /nix/store/q1rvc2s724gkfh45gvx0li2fm0dnfcbp-mesa-noglu-18.1.7-osmesa
shrinking /nix/store/q1rvc2s724gkfh45gvx0li2fm0dnfcbp-mesa-noglu-18.1.7-osmesa/lib/libOSMesa.so.8.0.0
strip is /nix/store/gsywj1aslzxxlgnarpl5h73f0fj0balx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q1rvc2s724gkfh45gvx0li2fm0dnfcbp-mesa-noglu-18.1.7-osmesa/lib
patching script interpreter paths in /nix/store/q1rvc2s724gkfh45gvx0li2fm0dnfcbp-mesa-noglu-18.1.7-osmesa
checking for references to /build in /nix/store/q1rvc2s724gkfh45gvx0li2fm0dnfcbp-mesa-noglu-18.1.7-osmesa...
/nix/store/dj5xm9hdkmk1m291a0faix3953ifsbxw-mesa-noglu-18.1.7
```
