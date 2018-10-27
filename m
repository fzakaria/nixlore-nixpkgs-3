From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsaTools: 1.1.6 -> 1.1.7
Date: Sat, 27 Oct 2018 11:25:15 +0000
Message-ID: <49236.c433612356@nixpkgs.nixlore.dev>
In-Reply-To: <49236@nixpkgs.nixlore.dev>
References: <49236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49236#issuecomment-433612356
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49236&attempt_id=dab584c8-5780-4ca6-91fc-3cf126449752)

Attempted: alsaTools

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pm9k8n6gxvfyavsj13w399774v2krbpy-alsa-tools-1.1.7/lib  /nix/store/pm9k8n6gxvfyavsj13w399774v2krbpy-alsa-tools-1.1.7/bin  /nix/store/pm9k8n6gxvfyavsj13w399774v2krbpy-alsa-tools-1.1.7/sbin
patching script interpreter paths in /nix/store/pm9k8n6gxvfyavsj13w399774v2krbpy-alsa-tools-1.1.7
/nix/store/pm9k8n6gxvfyavsj13w399774v2krbpy-alsa-tools-1.1.7/sbin/ld10k1d: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/pm9k8n6gxvfyavsj13w399774v2krbpy-alsa-tools-1.1.7/bin/init_live: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/pm9k8n6gxvfyavsj13w399774v2krbpy-alsa-tools-1.1.7/bin/init_audigy_eq10: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/pm9k8n6gxvfyavsj13w399774v2krbpy-alsa-tools-1.1.7/bin/init_audigy: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/pm9k8n6gxvfyavsj13w399774v2krbpy-alsa-tools-1.1.7...
moving /nix/store/pm9k8n6gxvfyavsj13w399774v2krbpy-alsa-tools-1.1.7/sbin/* to /nix/store/pm9k8n6gxvfyavsj13w399774v2krbpy-alsa-tools-1.1.7/bin
/nix/store/pm9k8n6gxvfyavsj13w399774v2krbpy-alsa-tools-1.1.7
```
