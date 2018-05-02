From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick7: 7.0.7-27 -> 7.0.7-29
Date: Wed, 02 May 2018 22:00:39 +0000
Message-ID: <39888.c386135101@nixpkgs.nixlore.dev>
In-Reply-To: <39888@nixpkgs.nixlore.dev>
References: <39888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39888#issuecomment-386135101
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39888&attempt_id=e51471fe-0c77-425e-9f9c-6086e1a397e3)

Attempted: imagemagick7

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/m5fydkcr9h5v251f65j4h642ybjxx4ri-imagemagick-7.0.7-29-dev/lib  /nix/store/m5fydkcr9h5v251f65j4h642ybjxx4ri-imagemagick-7.0.7-29-dev/bin
patching script interpreter paths in /nix/store/m5fydkcr9h5v251f65j4h642ybjxx4ri-imagemagick-7.0.7-29-dev
/nix/store/m5fydkcr9h5v251f65j4h642ybjxx4ri-imagemagick-7.0.7-29-dev/bin/Magick++-config: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/m5fydkcr9h5v251f65j4h642ybjxx4ri-imagemagick-7.0.7-29-dev/bin/MagickCore-config: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/m5fydkcr9h5v251f65j4h642ybjxx4ri-imagemagick-7.0.7-29-dev/bin/MagickWand-config: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/m5fydkcr9h5v251f65j4h642ybjxx4ri-imagemagick-7.0.7-29-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/42ms6k3k9yvvwiph955vy71vi1qz9y9w-imagemagick-7.0.7-29-doc
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/42ms6k3k9yvvwiph955vy71vi1qz9y9w-imagemagick-7.0.7-29-doc
checking for references to /build in /nix/store/42ms6k3k9yvvwiph955vy71vi1qz9y9w-imagemagick-7.0.7-29-doc...
```
