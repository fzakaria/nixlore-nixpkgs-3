From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick7: 7.0.7-32 -> 7.0.7-35
Date: Sat, 26 May 2018 21:45:18 +0000
Message-ID: <41116.c392290029@nixpkgs.nixlore.dev>
In-Reply-To: <41116@nixpkgs.nixlore.dev>
References: <41116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41116#issuecomment-392290029
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41116&attempt_id=30e945c7-24f7-45da-a1e1-8110f0273b71)

Attempted: imagemagick7

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/vl9kk6n5jixr91ks637wmyxh1kv3rvfv-imagemagick-7.0.7-35-dev
/nix/store/vl9kk6n5jixr91ks637wmyxh1kv3rvfv-imagemagick-7.0.7-35-dev/bin/MagickWand-config: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/ganbnzjzw6lq7gnw79pfln3y397bdjwn-imagemagick-7.0.7-35
/nix/store/vl9kk6n5jixr91ks637wmyxh1kv3rvfv-imagemagick-7.0.7-35-dev/bin/MagickCore-config: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/vl9kk6n5jixr91ks637wmyxh1kv3rvfv-imagemagick-7.0.7-35-dev/bin/Magick++-config: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/vl9kk6n5jixr91ks637wmyxh1kv3rvfv-imagemagick-7.0.7-35-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/qmwibrlkrnx4lmri19fa3msyafp7k4yy-imagemagick-7.0.7-35-doc
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qmwibrlkrnx4lmri19fa3msyafp7k4yy-imagemagick-7.0.7-35-doc
checking for references to /build in /nix/store/qmwibrlkrnx4lmri19fa3msyafp7k4yy-imagemagick-7.0.7-35-doc...
```
