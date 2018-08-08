From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: 8.6.4 -> 8.6.5
Date: Wed, 08 Aug 2018 08:27:12 +0000
Message-ID: <44683.c411328587@nixpkgs.nixlore.dev>
In-Reply-To: <44683@nixpkgs.nixlore.dev>
References: <44683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44683#issuecomment-411328587
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44683&attempt_id=2f0e03fc-9df1-4f95-8693-693418469f35)

Attempted: vips

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/m7jrhayk90gbag13fksb9r2kk463hzg7-vips-8.6.5
/nix/store/m7jrhayk90gbag13fksb9r2kk463hzg7-vips-8.6.5/bin/batch_rubber_sheet: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/m7jrhayk90gbag13fksb9r2kk463hzg7-vips-8.6.5/bin/vipsprofile: interpreter directive changed from "/usr/bin/python2" to "/nix/store/7sbvn0wgv7hsnxpss1jba723kx5nz6d4-python-2.7.15/bin/python2"
/nix/store/m7jrhayk90gbag13fksb9r2kk463hzg7-vips-8.6.5/bin/batch_crop: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/m7jrhayk90gbag13fksb9r2kk463hzg7-vips-8.6.5/bin/batch_image_convert: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/m7jrhayk90gbag13fksb9r2kk463hzg7-vips-8.6.5/bin/shrink_width: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/m7jrhayk90gbag13fksb9r2kk463hzg7-vips-8.6.5/bin/vips-8.6: interpreter directive changed from "/bin/bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
/nix/store/m7jrhayk90gbag13fksb9r2kk463hzg7-vips-8.6.5/bin/light_correct: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/m7jrhayk90gbag13fksb9r2kk463hzg7-vips-8.6.5...
/nix/store/m7jrhayk90gbag13fksb9r2kk463hzg7-vips-8.6.5
```
