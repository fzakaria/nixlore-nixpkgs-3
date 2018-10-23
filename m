From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlroots: remove broken tag
Date: Tue, 23 Oct 2018 10:38:40 +0000
Message-ID: <48869.c432194403@nixpkgs.nixlore.dev>
In-Reply-To: <48869@nixpkgs.nixlore.dev>
References: <48869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48869#issuecomment-432194403
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48869&attempt_id=c3f96b13-f9b9-4c9a-af2e-f2392101bf35)

Attempted: wlroots

Partial log (click to expand)
```
shrinking /nix/store/lkdvdkj5d67hixcyf15q59bsppcilmsa-wlroots-0.1-examples/bin/screencopy
shrinking /nix/store/lkdvdkj5d67hixcyf15q59bsppcilmsa-wlroots-0.1-examples/bin/layer-shell
shrinking /nix/store/lkdvdkj5d67hixcyf15q59bsppcilmsa-wlroots-0.1-examples/bin/input-method
shrinking /nix/store/lkdvdkj5d67hixcyf15q59bsppcilmsa-wlroots-0.1-examples/bin/text-input
shrinking /nix/store/lkdvdkj5d67hixcyf15q59bsppcilmsa-wlroots-0.1-examples/bin/rootston
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lkdvdkj5d67hixcyf15q59bsppcilmsa-wlroots-0.1-examples/lib  /nix/store/lkdvdkj5d67hixcyf15q59bsppcilmsa-wlroots-0.1-examples/bin
patching script interpreter paths in /nix/store/lkdvdkj5d67hixcyf15q59bsppcilmsa-wlroots-0.1-examples
checking for references to /build in /nix/store/lkdvdkj5d67hixcyf15q59bsppcilmsa-wlroots-0.1-examples...
/nix/store/955m89xjq78viykd20gmg07jmxwi2qa9-wlroots-0.1
```
