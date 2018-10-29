From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xapian: 1.4.7 -> 1.4.8, drop included patch
Date: Mon, 29 Oct 2018 13:42:47 +0000
Message-ID: <49394.c433914179@nixpkgs.nixlore.dev>
In-Reply-To: <49394@nixpkgs.nixlore.dev>
References: <49394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49394#issuecomment-433914179
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49394&attempt_id=df8130d7-7dea-4b8d-994b-68d9595803f3)

Attempted: xapian

Partial log (click to expand)
```
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/v4r7vy6727qryw2csi755n3hy9n7cwsf-xapian-1.4.8/lib  /nix/store/v4r7vy6727qryw2csi755n3hy9n7cwsf-xapian-1.4.8/bin
patching script interpreter paths in /nix/store/v4r7vy6727qryw2csi755n3hy9n7cwsf-xapian-1.4.8
/nix/store/v4r7vy6727qryw2csi755n3hy9n7cwsf-xapian-1.4.8/bin/xapian-config: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
gzipping man pages under /nix/store/ljym23kd639f0p2wck3vv1jvjbnsdwxp-xapian-1.4.8-man/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/ljym23kd639f0p2wck3vv1jvjbnsdwxp-xapian-1.4.8-man
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/c8r7008axnj3fy75sf05hslyildjsx6l-xapian-1.4.8-doc
/nix/store/v4r7vy6727qryw2csi755n3hy9n7cwsf-xapian-1.4.8
```
