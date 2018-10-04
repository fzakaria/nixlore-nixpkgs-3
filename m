From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick7: 7.0.8-6 -> 7.0.8-12
Date: Thu, 04 Oct 2018 06:30:33 +0000
Message-ID: <47851.c426900569@nixpkgs.nixlore.dev>
In-Reply-To: <47851@nixpkgs.nixlore.dev>
References: <47851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47851#issuecomment-426900569
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47851&attempt_id=5a509178-2810-4a9e-b296-3a9a7ccbb140)

Attempted: imagemagick7

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/nfnpdvzvwz1f3s43crrl7zglzn6y12ha-imagemagick-7.0.8-12-dev/lib  /nix/store/nfnpdvzvwz1f3s43crrl7zglzn6y12ha-imagemagick-7.0.8-12-dev/bin
patching script interpreter paths in /nix/store/nfnpdvzvwz1f3s43crrl7zglzn6y12ha-imagemagick-7.0.8-12-dev
/nix/store/nfnpdvzvwz1f3s43crrl7zglzn6y12ha-imagemagick-7.0.8-12-dev/bin/MagickWand-config: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/nfnpdvzvwz1f3s43crrl7zglzn6y12ha-imagemagick-7.0.8-12-dev/bin/MagickCore-config: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/nfnpdvzvwz1f3s43crrl7zglzn6y12ha-imagemagick-7.0.8-12-dev/bin/Magick++-config: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/nfnpdvzvwz1f3s43crrl7zglzn6y12ha-imagemagick-7.0.8-12-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/1hv14lp498dd9q4am6xr3kg0nxkn2bxx-imagemagick-7.0.8-12-doc
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/1hv14lp498dd9q4am6xr3kg0nxkn2bxx-imagemagick-7.0.8-12-doc
checking for references to /build in /nix/store/1hv14lp498dd9q4am6xr3kg0nxkn2bxx-imagemagick-7.0.8-12-doc...
```
