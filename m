From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Bump/pkgs
Date: Fri, 02 Nov 2018 22:09:39 +0000
Message-ID: <49659.c435523864@nixpkgs.nixlore.dev>
In-Reply-To: <49659@nixpkgs.nixlore.dev>
References: <49659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49659#issuecomment-435523864
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49659&attempt_id=22ffa97c-0f12-44af-be30-045ca8271f63)

Attempted: abcmidi

The following builds were skipped because they don't evaluate on aarch64-linux: josm

Partial log (click to expand)
```
shrinking /nix/store/pva5xf05ccfz3bpp7k82lw33b4dh6s66-abcMIDI-2018.10.25/bin/mftext
shrinking /nix/store/pva5xf05ccfz3bpp7k82lw33b4dh6s66-abcMIDI-2018.10.25/bin/abc2abc
shrinking /nix/store/pva5xf05ccfz3bpp7k82lw33b4dh6s66-abcMIDI-2018.10.25/bin/midi2abc
shrinking /nix/store/pva5xf05ccfz3bpp7k82lw33b4dh6s66-abcMIDI-2018.10.25/bin/abc2midi
gzipping man pages under /nix/store/pva5xf05ccfz3bpp7k82lw33b4dh6s66-abcMIDI-2018.10.25/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pva5xf05ccfz3bpp7k82lw33b4dh6s66-abcMIDI-2018.10.25/bin
patching script interpreter paths in /nix/store/pva5xf05ccfz3bpp7k82lw33b4dh6s66-abcMIDI-2018.10.25
checking for references to /build in /nix/store/pva5xf05ccfz3bpp7k82lw33b4dh6s66-abcMIDI-2018.10.25...
/nix/store/pva5xf05ccfz3bpp7k82lw33b4dh6s66-abcMIDI-2018.10.25
```
