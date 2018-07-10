From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kail: init at 0.6.0
Date: Tue, 10 Jul 2018 10:46:20 +0000
Message-ID: <43278.c403780773@nixpkgs.nixlore.dev>
In-Reply-To: <43278@nixpkgs.nixlore.dev>
References: <43278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43278#issuecomment-403780773
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43278&attempt_id=3148572e-ca8f-4486-94c9-fd78fb5e93c9)

Attempted: kail

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/ylz8sl8jykcv15askbfib2yx9fnlv1hr-kail-0.6.0-bin/bin 
patching script interpreter paths in /nix/store/ylz8sl8jykcv15askbfib2yx9fnlv1hr-kail-0.6.0-bin
checking for references to /tmp/nix-build-kail-0.6.0.drv-0 in /nix/store/ylz8sl8jykcv15askbfib2yx9fnlv1hr-kail-0.6.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/mf3g7rp64iqjrkdwa8lwf04xdq6gxil3-kail-0.6.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/mf3g7rp64iqjrkdwa8lwf04xdq6gxil3-kail-0.6.0
/nix/store/mf3g7rp64iqjrkdwa8lwf04xdq6gxil3-kail-0.6.0/share/go/src/github.com/boz/kail/release.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/mf3g7rp64iqjrkdwa8lwf04xdq6gxil3-kail-0.6.0/share/go/src/github.com/boz/kail/_example/demo.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /tmp/nix-build-kail-0.6.0.drv-0 in /nix/store/mf3g7rp64iqjrkdwa8lwf04xdq6gxil3-kail-0.6.0...
/nix/store/ylz8sl8jykcv15askbfib2yx9fnlv1hr-kail-0.6.0-bin
```
