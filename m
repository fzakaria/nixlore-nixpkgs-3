From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick7: 7.0.8-12 -> 7.0.8-14
Date: Mon, 29 Oct 2018 15:07:33 +0000
Message-ID: <49298.c433946412@nixpkgs.nixlore.dev>
In-Reply-To: <49298@nixpkgs.nixlore.dev>
References: <49298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49298#issuecomment-433946412
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49298&attempt_id=183bc298-a230-43a7-a51c-a629dd634b05)

Attempted: imagemagick7

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/28fakwr25hi26v86nmac41izmqzb1w84-imagemagick-7.0.8-14-dev/lib  /nix/store/28fakwr25hi26v86nmac41izmqzb1w84-imagemagick-7.0.8-14-dev/bin
patching script interpreter paths in /nix/store/28fakwr25hi26v86nmac41izmqzb1w84-imagemagick-7.0.8-14-dev
/nix/store/28fakwr25hi26v86nmac41izmqzb1w84-imagemagick-7.0.8-14-dev/bin/Magick++-config: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/28fakwr25hi26v86nmac41izmqzb1w84-imagemagick-7.0.8-14-dev/bin/MagickWand-config: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/28fakwr25hi26v86nmac41izmqzb1w84-imagemagick-7.0.8-14-dev/bin/MagickCore-config: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/28fakwr25hi26v86nmac41izmqzb1w84-imagemagick-7.0.8-14-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/5i4arma3hifp62yry8bdl1pqyf38vx7s-imagemagick-7.0.8-14-doc
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5i4arma3hifp62yry8bdl1pqyf38vx7s-imagemagick-7.0.8-14-doc
checking for references to /build in /nix/store/5i4arma3hifp62yry8bdl1pqyf38vx7s-imagemagick-7.0.8-14-doc...
```
