From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: Add darwin support
Date: Tue, 21 Aug 2018 08:31:50 +0000
Message-ID: <45420.c414595241@nixpkgs.nixlore.dev>
In-Reply-To: <45420@nixpkgs.nixlore.dev>
References: <45420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45420#issuecomment-414595241
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45420&attempt_id=64fec037-5fa9-4585-88d4-cc6b1cb40866)

Attempted: vips

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/v8156p6n9372hd1drx1bj457wvaqzqbx-vips-8.6.5
/nix/store/v8156p6n9372hd1drx1bj457wvaqzqbx-vips-8.6.5/bin/vips-8.6: interpreter directive changed from "/bin/bash" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/bash"
/nix/store/v8156p6n9372hd1drx1bj457wvaqzqbx-vips-8.6.5/bin/vipsprofile: interpreter directive changed from "/usr/bin/python2" to "/nix/store/acbsqlqwlslqxxmihvcr2hi6rp07jfjb-python-2.7.15/bin/python2"
/nix/store/v8156p6n9372hd1drx1bj457wvaqzqbx-vips-8.6.5/bin/batch_crop: interpreter directive changed from "/bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
/nix/store/v8156p6n9372hd1drx1bj457wvaqzqbx-vips-8.6.5/bin/batch_rubber_sheet: interpreter directive changed from "/bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
/nix/store/v8156p6n9372hd1drx1bj457wvaqzqbx-vips-8.6.5/bin/batch_image_convert: interpreter directive changed from "/bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
/nix/store/v8156p6n9372hd1drx1bj457wvaqzqbx-vips-8.6.5/bin/shrink_width: interpreter directive changed from "/bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
/nix/store/v8156p6n9372hd1drx1bj457wvaqzqbx-vips-8.6.5/bin/light_correct: interpreter directive changed from "/bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/v8156p6n9372hd1drx1bj457wvaqzqbx-vips-8.6.5...
/nix/store/v8156p6n9372hd1drx1bj457wvaqzqbx-vips-8.6.5
```
