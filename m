From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrbk: 0.26.0 -> 0.26.1
Date: Wed, 14 Mar 2018 07:22:35 +0000
Message-ID: <36962.c372927474@nixpkgs.nixlore.dev>
In-Reply-To: <36962@nixpkgs.nixlore.dev>
References: <36962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36962#issuecomment-372927474
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36962&attempt_id=1877066d-f017-454b-8947-7f6d41aeb282)

Attempted: btrbk

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7sylf9ajn9ryic3752af47dsd93c82sc-btrbk-0.26.1/lib  /nix/store/7sylf9ajn9ryic3752af47dsd93c82sc-btrbk-0.26.1/sbin 
patching script interpreter paths in /nix/store/7sylf9ajn9ryic3752af47dsd93c82sc-btrbk-0.26.1
/nix/store/7sylf9ajn9ryic3752af47dsd93c82sc-btrbk-0.26.1/share/btrbk/scripts/ssh_filter_btrbk.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/7sylf9ajn9ryic3752af47dsd93c82sc-btrbk-0.26.1/share/btrbk/scripts/raw_suffix2sidecar: interpreter directive changed from "/usr/bin/perl" to "/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/bin/perl"
/nix/store/7sylf9ajn9ryic3752af47dsd93c82sc-btrbk-0.26.1/share/btrbk/scripts/btrbk-mail: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/7sylf9ajn9ryic3752af47dsd93c82sc-btrbk-0.26.1/sbin/.btrbk-wrapped: interpreter directive changed from "/usr/bin/perl" to "/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/bin/perl"
checking for references to /tmp/nix-build-btrbk-0.26.1.drv-0 in /nix/store/7sylf9ajn9ryic3752af47dsd93c82sc-btrbk-0.26.1...
moving /nix/store/7sylf9ajn9ryic3752af47dsd93c82sc-btrbk-0.26.1/sbin/* to /nix/store/7sylf9ajn9ryic3752af47dsd93c82sc-btrbk-0.26.1/bin
/nix/store/7sylf9ajn9ryic3752af47dsd93c82sc-btrbk-0.26.1
```
