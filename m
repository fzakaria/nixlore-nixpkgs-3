From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsaUtils: 1.1.6 -> 1.1.7
Date: Sat, 27 Oct 2018 11:23:03 +0000
Message-ID: <49237.c433612214@nixpkgs.nixlore.dev>
In-Reply-To: <49237@nixpkgs.nixlore.dev>
References: <49237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49237#issuecomment-433612214
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49237&attempt_id=ce9592d8-196c-4256-80a2-76df20ecd5b0)

Attempted: alsaUtils

Partial log (click to expand)
```
shrinking /nix/store/3ng3x23gwfbcf0gmihs08jbd70slmxpi-alsa-utils-1.1.7/sbin/alsactl
gzipping man pages under /nix/store/3ng3x23gwfbcf0gmihs08jbd70slmxpi-alsa-utils-1.1.7/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3ng3x23gwfbcf0gmihs08jbd70slmxpi-alsa-utils-1.1.7/lib  /nix/store/3ng3x23gwfbcf0gmihs08jbd70slmxpi-alsa-utils-1.1.7/bin  /nix/store/3ng3x23gwfbcf0gmihs08jbd70slmxpi-alsa-utils-1.1.7/sbin
patching script interpreter paths in /nix/store/3ng3x23gwfbcf0gmihs08jbd70slmxpi-alsa-utils-1.1.7
/nix/store/3ng3x23gwfbcf0gmihs08jbd70slmxpi-alsa-utils-1.1.7/sbin/alsabat-test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/3ng3x23gwfbcf0gmihs08jbd70slmxpi-alsa-utils-1.1.7/sbin/alsaconf: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/3ng3x23gwfbcf0gmihs08jbd70slmxpi-alsa-utils-1.1.7/sbin/alsa-info.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/3ng3x23gwfbcf0gmihs08jbd70slmxpi-alsa-utils-1.1.7...
moving /nix/store/3ng3x23gwfbcf0gmihs08jbd70slmxpi-alsa-utils-1.1.7/sbin/* to /nix/store/3ng3x23gwfbcf0gmihs08jbd70slmxpi-alsa-utils-1.1.7/bin
```
