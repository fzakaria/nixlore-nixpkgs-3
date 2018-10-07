From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vips: 8.6.5 -> 8.7.0
Date: Sun, 07 Oct 2018 23:34:10 +0000
Message-ID: <46945.c427696482@nixpkgs.nixlore.dev>
In-Reply-To: <46945@nixpkgs.nixlore.dev>
References: <46945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46945#issuecomment-427696482
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46945&attempt_id=4e4a3c81-628b-49e8-9080-225dc01a705b)

Attempted: vips

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/hv512z1sl6hgybjs9bjcagq5idbmcdlz-vips-8.7.0
/nix/store/hv512z1sl6hgybjs9bjcagq5idbmcdlz-vips-8.7.0/bin/vips-8.7: interpreter directive changed from "/bin/bash" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/bash"
/nix/store/hv512z1sl6hgybjs9bjcagq5idbmcdlz-vips-8.7.0/bin/vipsprofile: interpreter directive changed from "/usr/bin/python2" to "/nix/store/hwvbbmqyshry7q5r6qb612i12z8pgva9-python-2.7.15/bin/python2"
/nix/store/hv512z1sl6hgybjs9bjcagq5idbmcdlz-vips-8.7.0/bin/batch_crop: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/hv512z1sl6hgybjs9bjcagq5idbmcdlz-vips-8.7.0/bin/batch_rubber_sheet: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/hv512z1sl6hgybjs9bjcagq5idbmcdlz-vips-8.7.0/bin/batch_image_convert: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/hv512z1sl6hgybjs9bjcagq5idbmcdlz-vips-8.7.0/bin/shrink_width: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/hv512z1sl6hgybjs9bjcagq5idbmcdlz-vips-8.7.0/bin/light_correct: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/hv512z1sl6hgybjs9bjcagq5idbmcdlz-vips-8.7.0...
/nix/store/hv512z1sl6hgybjs9bjcagq5idbmcdlz-vips-8.7.0
```
