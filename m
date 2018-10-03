From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtools: 4.0.18 -> 4.0.19
Date: Wed, 03 Oct 2018 12:57:21 +0000
Message-ID: <47750.c426627580@nixpkgs.nixlore.dev>
In-Reply-To: <47750@nixpkgs.nixlore.dev>
References: <47750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47750#issuecomment-426627580
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47750&attempt_id=1c542146-9bb2-40a9-bb4f-33bf8d20eb99)

Attempted: mtools

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/gavcdh0xvgimjss4bgjig6dpnzbfsyyb-mtools-4.0.19/bin
patching script interpreter paths in /nix/store/gavcdh0xvgimjss4bgjig6dpnzbfsyyb-mtools-4.0.19
/nix/store/gavcdh0xvgimjss4bgjig6dpnzbfsyyb-mtools-4.0.19/bin/mxtar: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/gavcdh0xvgimjss4bgjig6dpnzbfsyyb-mtools-4.0.19/bin/mcheck: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/gavcdh0xvgimjss4bgjig6dpnzbfsyyb-mtools-4.0.19/bin/mcomp: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/gavcdh0xvgimjss4bgjig6dpnzbfsyyb-mtools-4.0.19/bin/uz: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/gavcdh0xvgimjss4bgjig6dpnzbfsyyb-mtools-4.0.19/bin/amuFormat.sh: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/gavcdh0xvgimjss4bgjig6dpnzbfsyyb-mtools-4.0.19/bin/tgz: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/gavcdh0xvgimjss4bgjig6dpnzbfsyyb-mtools-4.0.19...
/nix/store/gavcdh0xvgimjss4bgjig6dpnzbfsyyb-mtools-4.0.19
```
