From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8_6_x: 6.2.414.27 -> 6.9.427.14
Date: Fri, 07 Sep 2018 21:51:39 +0000
Message-ID: <46113.c419575277@nixpkgs.nixlore.dev>
In-Reply-To: <46113@nixpkgs.nixlore.dev>
References: <46113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46113#issuecomment-419575277
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46113&attempt_id=3723f64e-bd25-4f55-bb58-54515420beab)

Attempted: v8_6_x

Partial log (click to expand)
```
[1215/1324] STAMP obj/v8_base.stamp
[1216/1324] STAMP obj/v8_initializers.stamp
[1217/1324] STAMP obj/v8_nosnapshot.stamp
[1218/1324] STAMP obj/v8_init.stamp
[1219/1324] LINK ./mksnapshot
[1220/1324] ACTION //:run_mksnapshot_default(//build/toolchain/linux:x64)
[1221/1324] STAMP obj/run_mksnapshot_default.stamp
[1222/1324] STAMP obj/d8.inputdeps.stamp
building of '/nix/store/bnixqsy1p6ymq6r3lgbsivrhywcx1kzm-v8-6.9.427.14.drv' timed out after 1800 seconds
error: build of '/nix/store/bnixqsy1p6ymq6r3lgbsivrhywcx1kzm-v8-6.9.427.14.drv' failed
```
