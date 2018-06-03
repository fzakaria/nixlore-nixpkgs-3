From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imagemagick: depend on fftw for fft feature
Date: Sun, 03 Jun 2018 16:43:23 +0000
Message-ID: <41409.c394174750@nixpkgs.nixlore.dev>
In-Reply-To: <41409@nixpkgs.nixlore.dev>
References: <41409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41409#issuecomment-394174750
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41409&attempt_id=a571e5f7-3a93-4f6f-8bfe-42abd1b3745d)

Attempted: imagemagick

Partial log (click to expand)
```
/nix/store/3wl04hp84d706b5m5z4bj0hp0bf91f21-imagemagick-6.9.9-34-dev/bin/Magick++-config: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/3wl04hp84d706b5m5z4bj0hp0bf91f21-imagemagick-6.9.9-34-dev/bin/MagickWand-config: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/3wl04hp84d706b5m5z4bj0hp0bf91f21-imagemagick-6.9.9-34-dev/bin/MagickCore-config: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/3wl04hp84d706b5m5z4bj0hp0bf91f21-imagemagick-6.9.9-34-dev/bin/Magick-config: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/3wl04hp84d706b5m5z4bj0hp0bf91f21-imagemagick-6.9.9-34-dev/bin/Wand-config: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/3wl04hp84d706b5m5z4bj0hp0bf91f21-imagemagick-6.9.9-34-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/29ifdlcd8gyfjpy5p1l1cdxjqgp47nad-imagemagick-6.9.9-34-doc
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/29ifdlcd8gyfjpy5p1l1cdxjqgp47nad-imagemagick-6.9.9-34-doc
checking for references to /build in /nix/store/29ifdlcd8gyfjpy5p1l1cdxjqgp47nad-imagemagick-6.9.9-34-doc...
```
