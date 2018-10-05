From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick7: 7.0.8-6 -> 7.0.8-12
Date: Fri, 05 Oct 2018 13:45:30 +0000
Message-ID: <47851.c427371181@nixpkgs.nixlore.dev>
In-Reply-To: <47851@nixpkgs.nixlore.dev>
References: <47851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47851#issuecomment-427371181
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47851&attempt_id=4a5cb85f-84ab-41e5-a33d-d2abc8b97514)

Attempted: imagemagick7

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/4xsnm503ljc3i9kvbh6hlwfsnq4i6w0z-imagemagick-7.0.8-12-dev/lib  /nix/store/4xsnm503ljc3i9kvbh6hlwfsnq4i6w0z-imagemagick-7.0.8-12-dev/bin
patching script interpreter paths in /nix/store/4xsnm503ljc3i9kvbh6hlwfsnq4i6w0z-imagemagick-7.0.8-12-dev
/nix/store/4xsnm503ljc3i9kvbh6hlwfsnq4i6w0z-imagemagick-7.0.8-12-dev/bin/MagickWand-config: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/4xsnm503ljc3i9kvbh6hlwfsnq4i6w0z-imagemagick-7.0.8-12-dev/bin/MagickCore-config: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/4xsnm503ljc3i9kvbh6hlwfsnq4i6w0z-imagemagick-7.0.8-12-dev/bin/Magick++-config: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/4xsnm503ljc3i9kvbh6hlwfsnq4i6w0z-imagemagick-7.0.8-12-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/v686qqacqx2skb8g4iygaqrlkn2qn7l2-imagemagick-7.0.8-12-doc
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/v686qqacqx2skb8g4iygaqrlkn2qn7l2-imagemagick-7.0.8-12-doc
checking for references to /build in /nix/store/v686qqacqx2skb8g4iygaqrlkn2qn7l2-imagemagick-7.0.8-12-doc...
```
