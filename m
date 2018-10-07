From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vips: 8.6.5 -> 8.7.0
Date: Sun, 07 Oct 2018 23:34:34 +0000
Message-ID: <46945.c427696503@nixpkgs.nixlore.dev>
In-Reply-To: <46945@nixpkgs.nixlore.dev>
References: <46945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46945#issuecomment-427696503
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46945&attempt_id=9a1546a1-57db-4003-bf12-bd7342d44a6b)

Attempted: vips

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/p9pbznjyxwchy07804p0rdp6j640k9l6-vips-8.7.0
/nix/store/p9pbznjyxwchy07804p0rdp6j640k9l6-vips-8.7.0/bin/vips-8.7: interpreter directive changed from "/bin/bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
/nix/store/p9pbznjyxwchy07804p0rdp6j640k9l6-vips-8.7.0/bin/batch_rubber_sheet: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/p9pbznjyxwchy07804p0rdp6j640k9l6-vips-8.7.0/bin/vipsprofile: interpreter directive changed from "/usr/bin/python2" to "/nix/store/25z9ppmwr6pjy039lkfywabg422clgn6-python-2.7.15/bin/python2"
/nix/store/p9pbznjyxwchy07804p0rdp6j640k9l6-vips-8.7.0/bin/batch_crop: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/p9pbznjyxwchy07804p0rdp6j640k9l6-vips-8.7.0/bin/batch_image_convert: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/p9pbznjyxwchy07804p0rdp6j640k9l6-vips-8.7.0/bin/shrink_width: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/p9pbznjyxwchy07804p0rdp6j640k9l6-vips-8.7.0/bin/light_correct: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/p9pbznjyxwchy07804p0rdp6j640k9l6-vips-8.7.0...
/nix/store/p9pbznjyxwchy07804p0rdp6j640k9l6-vips-8.7.0
```
