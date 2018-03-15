From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pkgs: some speech-related things
Date: Thu, 15 Mar 2018 07:56:40 +0000
Message-ID: <37068.c373291229@nixpkgs.nixlore.dev>
In-Reply-To: <37068@nixpkgs.nixlore.dev>
References: <37068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37068#issuecomment-373291229
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37068&attempt_id=47466893-58b0-4f41-93ac-749382a463cf)

Attempted: speech-tools

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nzr3cvqwjwf23hzf1kwy1hvxq4rsy7yi-speech_tools-2.5.0/lib  /nix/store/nzr3cvqwjwf23hzf1kwy1hvxq4rsy7yi-speech_tools-2.5.0/bin
patching script interpreter paths in /nix/store/nzr3cvqwjwf23hzf1kwy1hvxq4rsy7yi-speech_tools-2.5.0
/nix/store/nzr3cvqwjwf23hzf1kwy1hvxq4rsy7yi-speech_tools-2.5.0/bin/resynth: interpreter directive changed from "/bin/sh -eu" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh -eu"
/nix/store/nzr3cvqwjwf23hzf1kwy1hvxq4rsy7yi-speech_tools-2.5.0/bin/make_wagon_desc: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/nzr3cvqwjwf23hzf1kwy1hvxq4rsy7yi-speech_tools-2.5.0/bin/est_program: interpreter directive changed from " /bin/sh -eu" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh -eu"
/nix/store/nzr3cvqwjwf23hzf1kwy1hvxq4rsy7yi-speech_tools-2.5.0/bin/est_gdb: interpreter directive changed from "/bin/sh -eux" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh -eux"
/nix/store/nzr3cvqwjwf23hzf1kwy1hvxq4rsy7yi-speech_tools-2.5.0/bin/est_examples: interpreter directive changed from " /bin/sh -eu" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh -eu"
checking for references to /build in /nix/store/nzr3cvqwjwf23hzf1kwy1hvxq4rsy7yi-speech_tools-2.5.0...
/nix/store/nzr3cvqwjwf23hzf1kwy1hvxq4rsy7yi-speech_tools-2.5.0
```
