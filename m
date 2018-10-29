From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick7: 7.0.8-12 -> 7.0.8-14
Date: Mon, 29 Oct 2018 15:14:46 +0000
Message-ID: <49298.c433949266@nixpkgs.nixlore.dev>
In-Reply-To: <49298@nixpkgs.nixlore.dev>
References: <49298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49298#issuecomment-433949266
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49298&attempt_id=7f77b1f8-061c-43ab-8fb2-e801de43a984)

Attempted: imagemagick7_light, imagemagick7Big, vapoursynth

Partial log (click to expand)
```
/nix/store/1a0qlinkzr6q1i16rl5v5cawzihih43j-imagemagick-7.0.8-14/lib/libMagickCore-7.Q16HDRI.6.dylib: fixing dylib
/nix/store/1a0qlinkzr6q1i16rl5v5cawzihih43j-imagemagick-7.0.8-14/lib/libMagickWand-7.Q16HDRI.6.dylib: fixing dylib
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/46qf0mn335ij2s9npcwb2q3byvaqqk02-imagemagick-7.0.8-14-dev/lib  /nix/store/46qf0mn335ij2s9npcwb2q3byvaqqk02-imagemagick-7.0.8-14-dev/bin
patching script interpreter paths in /nix/store/46qf0mn335ij2s9npcwb2q3byvaqqk02-imagemagick-7.0.8-14-dev
/nix/store/46qf0mn335ij2s9npcwb2q3byvaqqk02-imagemagick-7.0.8-14-dev/bin/Magick++-config: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/46qf0mn335ij2s9npcwb2q3byvaqqk02-imagemagick-7.0.8-14-dev/bin/MagickCore-config: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/46qf0mn335ij2s9npcwb2q3byvaqqk02-imagemagick-7.0.8-14-dev/bin/MagickWand-config: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/xdd5nn1ywbslr43qxm66k8xp6wdg3idl-imagemagick-7.0.8-14-doc
```
