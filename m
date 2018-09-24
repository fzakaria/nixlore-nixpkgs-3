From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iputils: upstream fixes for musl
Date: Mon, 24 Sep 2018 15:37:11 +0000
Message-ID: <47275.c424019939@nixpkgs.nixlore.dev>
In-Reply-To: <47275@nixpkgs.nixlore.dev>
References: <47275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47275#issuecomment-424019939
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47275&attempt_id=5459e2d5-8ef2-4776-ab54-102b443cd5d9)

Attempted: iputils

Partial log (click to expand)
```
shrinking /nix/store/qgfdbl3gnidqacp7ipvs9irgy4nnbfvm-iputils-20180629/bin/traceroute6
shrinking /nix/store/qgfdbl3gnidqacp7ipvs9irgy4nnbfvm-iputils-20180629/bin/ninfod
shrinking /nix/store/qgfdbl3gnidqacp7ipvs9irgy4nnbfvm-iputils-20180629/bin/clockdiff
gzipping man pages under /nix/store/qgfdbl3gnidqacp7ipvs9irgy4nnbfvm-iputils-20180629/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qgfdbl3gnidqacp7ipvs9irgy4nnbfvm-iputils-20180629/bin
patching script interpreter paths in /nix/store/qgfdbl3gnidqacp7ipvs9irgy4nnbfvm-iputils-20180629
/nix/store/qgfdbl3gnidqacp7ipvs9irgy4nnbfvm-iputils-20180629/bin/ipg: interpreter directive changed from " /bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/qgfdbl3gnidqacp7ipvs9irgy4nnbfvm-iputils-20180629...
/nix/store/qgfdbl3gnidqacp7ipvs9irgy4nnbfvm-iputils-20180629
```
