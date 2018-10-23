From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 2.3.4 -> 2.4
Date: Tue, 23 Oct 2018 11:01:36 +0000
Message-ID: <48872.c432201016@nixpkgs.nixlore.dev>
In-Reply-To: <48872@nixpkgs.nixlore.dev>
References: <48872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48872#issuecomment-432201016
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48872&attempt_id=f15f5705-0fc1-41cc-89b1-c3bacb5eb0b3)

Attempted: xpra

Partial log (click to expand)
```
/nix/store/blr7a4kg4cb1srnb60jfp82fa7ba1ms7-xpra-2.4/lib/xpra/gnome-open: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/blr7a4kg4cb1srnb60jfp82fa7ba1ms7-xpra-2.4/lib/xpra/gvfs-open: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/blr7a4kg4cb1srnb60jfp82fa7ba1ms7-xpra-2.4/bin/.xpra_udev_product_version-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/blr7a4kg4cb1srnb60jfp82fa7ba1ms7-xpra-2.4/bin/.xpra_Xdummy-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/blr7a4kg4cb1srnb60jfp82fa7ba1ms7-xpra-2.4...
wrapping `/nix/store/blr7a4kg4cb1srnb60jfp82fa7ba1ms7-xpra-2.4/bin/.xpra_launcher-wrapped'...
wrapping `/nix/store/blr7a4kg4cb1srnb60jfp82fa7ba1ms7-xpra-2.4/bin/.xpra_signal_listener-wrapped'...
wrapping `/nix/store/blr7a4kg4cb1srnb60jfp82fa7ba1ms7-xpra-2.4/bin/.xpra-wrapped'...
wrapping `/nix/store/blr7a4kg4cb1srnb60jfp82fa7ba1ms7-xpra-2.4/bin/.xpra_browser-wrapped'...
/nix/store/blr7a4kg4cb1srnb60jfp82fa7ba1ms7-xpra-2.4
```
