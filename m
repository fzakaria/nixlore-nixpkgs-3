From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Bump/pkgs
Date: Fri, 02 Nov 2018 22:10:09 +0000
Message-ID: <49659.c435523945@nixpkgs.nixlore.dev>
In-Reply-To: <49659@nixpkgs.nixlore.dev>
References: <49659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49659#issuecomment-435523945
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49659&attempt_id=45f1cf72-d404-4f18-af84-822d2eb4b60c)

Attempted: abcmidi, josm

Partial log (click to expand)
```
shrinking /nix/store/c54y8lrw9vmviyl0qgd4yijsv494zbk8-abcMIDI-2018.10.25/bin/midi2abc
shrinking /nix/store/c54y8lrw9vmviyl0qgd4yijsv494zbk8-abcMIDI-2018.10.25/bin/abcmatch
shrinking /nix/store/c54y8lrw9vmviyl0qgd4yijsv494zbk8-abcMIDI-2018.10.25/bin/midicopy
gzipping man pages under /nix/store/c54y8lrw9vmviyl0qgd4yijsv494zbk8-abcMIDI-2018.10.25/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c54y8lrw9vmviyl0qgd4yijsv494zbk8-abcMIDI-2018.10.25/bin
patching script interpreter paths in /nix/store/c54y8lrw9vmviyl0qgd4yijsv494zbk8-abcMIDI-2018.10.25
checking for references to /build in /nix/store/c54y8lrw9vmviyl0qgd4yijsv494zbk8-abcMIDI-2018.10.25...
/nix/store/c54y8lrw9vmviyl0qgd4yijsv494zbk8-abcMIDI-2018.10.25
/nix/store/8j8h8gn22r0kbbc647siqjxcz9cwmv7q-josm-14382
```
