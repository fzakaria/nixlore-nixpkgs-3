From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] at-spi2-atk, at-spi2-core, clutter-gtk, fribidi: updates, build with meson, adding updareScript
Date: Fri, 08 Jun 2018 01:23:28 +0000
Message-ID: <41365.c395616135@nixpkgs.nixlore.dev>
In-Reply-To: <41365@nixpkgs.nixlore.dev>
References: <41365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41365#issuecomment-395616135
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41365&attempt_id=24903e22-0a23-442f-8ac7-0bc87eb88097)

Attempted: at-spi2-core, at-spi2-atk, clutter-gtk, fribidi, gnome3.lightsoff

Partial log (click to expand)
```
glibPreFixupPhase
hicolorPreFixupPhase
post-installation fixup
Wrapping program /nix/store/g480s3qadzgpqjr8ipa86viqp3r49xm7-lightsoff-3.28.0/bin/lightsoff
shrinking RPATHs of ELF executables and libraries in /nix/store/g480s3qadzgpqjr8ipa86viqp3r49xm7-lightsoff-3.28.0
shrinking /nix/store/g480s3qadzgpqjr8ipa86viqp3r49xm7-lightsoff-3.28.0/bin/.lightsoff-wrapped
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g480s3qadzgpqjr8ipa86viqp3r49xm7-lightsoff-3.28.0/bin
patching script interpreter paths in /nix/store/g480s3qadzgpqjr8ipa86viqp3r49xm7-lightsoff-3.28.0
checking for references to /build in /nix/store/g480s3qadzgpqjr8ipa86viqp3r49xm7-lightsoff-3.28.0...
```
