From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: 8.7.0 -> 8.7.1
Date: Thu, 08 Nov 2018 17:52:58 +0000
Message-ID: <49923.c437094785@nixpkgs.nixlore.dev>
In-Reply-To: <49923@nixpkgs.nixlore.dev>
References: <49923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49923#issuecomment-437094785
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49923&attempt_id=62d0f28a-64ae-4178-9ed0-3cce6a7a39de)

Attempted: vips

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/3lw84n49wkc1mf37mqmlqxamimnswa86-vips-8.7.1
/nix/store/3lw84n49wkc1mf37mqmlqxamimnswa86-vips-8.7.1/bin/shrink_width: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/3lw84n49wkc1mf37mqmlqxamimnswa86-vips-8.7.1/bin/batch_image_convert: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/3lw84n49wkc1mf37mqmlqxamimnswa86-vips-8.7.1/bin/vips-8.7: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/3lw84n49wkc1mf37mqmlqxamimnswa86-vips-8.7.1/bin/light_correct: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/3lw84n49wkc1mf37mqmlqxamimnswa86-vips-8.7.1/bin/batch_rubber_sheet: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/3lw84n49wkc1mf37mqmlqxamimnswa86-vips-8.7.1/bin/vipsprofile: interpreter directive changed from "/usr/bin/python2" to "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python2"
/nix/store/3lw84n49wkc1mf37mqmlqxamimnswa86-vips-8.7.1/bin/batch_crop: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/3lw84n49wkc1mf37mqmlqxamimnswa86-vips-8.7.1...
/nix/store/3lw84n49wkc1mf37mqmlqxamimnswa86-vips-8.7.1
```
