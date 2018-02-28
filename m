From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundtouch: 1.9.2 -> 2.0.0
Date: Wed, 28 Feb 2018 04:15:39 +0000
Message-ID: <36028.c369116245@nixpkgs.nixlore.dev>
In-Reply-To: <36028@nixpkgs.nixlore.dev>
References: <36028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36028#issuecomment-369116245
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36028&attempt_id=76a944db-a380-4350-8e1b-ecba91f25fa0)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-soundtouch-2.0.0.drv-0/soundtouch'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mccg5fjzlk40fic8crh6mj0nknwmr774-soundtouch-2.0.0
shrinking /nix/store/mccg5fjzlk40fic8crh6mj0nknwmr774-soundtouch-2.0.0/bin/soundstretch
shrinking /nix/store/mccg5fjzlk40fic8crh6mj0nknwmr774-soundtouch-2.0.0/lib/libSoundTouch.so.1.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mccg5fjzlk40fic8crh6mj0nknwmr774-soundtouch-2.0.0/lib  /nix/store/mccg5fjzlk40fic8crh6mj0nknwmr774-soundtouch-2.0.0/bin 
patching script interpreter paths in /nix/store/mccg5fjzlk40fic8crh6mj0nknwmr774-soundtouch-2.0.0
checking for references to /tmp/nix-build-soundtouch-2.0.0.drv-0 in /nix/store/mccg5fjzlk40fic8crh6mj0nknwmr774-soundtouch-2.0.0...
/nix/store/mccg5fjzlk40fic8crh6mj0nknwmr774-soundtouch-2.0.0
```
