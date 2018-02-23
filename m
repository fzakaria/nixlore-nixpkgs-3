From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_monkeysphere:_wrap_the_monkeysphere_executable_?= =?utf-8?q?with_the_necessary_crypto_libraries_=E2=80=A6?=
Date: Fri, 23 Feb 2018 03:00:08 +0000
Message-ID: <35361.c367895459@nixpkgs.nixlore.dev>
In-Reply-To: <35361@nixpkgs.nixlore.dev>
References: <35361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35361#issuecomment-367895459
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35361&attempt_id=91bbfa2f-c910-4519-8a07-f63871b9424c)

Partial log (click to expand)
```
/nix/store/l890x3dpvqb312rgggcg68kxl77zcz38-monkeysphere-0.37/bin/.monkeysphere-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/l890x3dpvqb312rgggcg68kxl77zcz38-monkeysphere-0.37/share/monkeysphere/transitions/0.23: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/l890x3dpvqb312rgggcg68kxl77zcz38-monkeysphere-0.37/share/monkeysphere/transitions/0.28: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/l890x3dpvqb312rgggcg68kxl77zcz38-monkeysphere-0.37/share/monkeysphere/common: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/l890x3dpvqb312rgggcg68kxl77zcz38-monkeysphere-0.37/share/monkeysphere/keytrans: interpreter directive changed from "/usr/bin/perl" to "/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/bin/perl"
/nix/store/l890x3dpvqb312rgggcg68kxl77zcz38-monkeysphere-0.37/share/monkeysphere/monkeysphere-authentication-keys-for-user: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/l890x3dpvqb312rgggcg68kxl77zcz38-monkeysphere-0.37/share/monkeysphere/checkperms: interpreter directive changed from "/usr/bin/perl" to "/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/bin/perl"
checking for references to /tmp/nix-build-monkeysphere-0.37.drv-0 in /nix/store/l890x3dpvqb312rgggcg68kxl77zcz38-monkeysphere-0.37...
moving /nix/store/l890x3dpvqb312rgggcg68kxl77zcz38-monkeysphere-0.37/sbin/* to /nix/store/l890x3dpvqb312rgggcg68kxl77zcz38-monkeysphere-0.37/bin
/nix/store/l890x3dpvqb312rgggcg68kxl77zcz38-monkeysphere-0.37
```
