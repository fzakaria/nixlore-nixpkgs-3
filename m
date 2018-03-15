From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pkgs: some speech-related things
Date: Thu, 15 Mar 2018 08:47:26 +0000
Message-ID: <37068.c373302509@nixpkgs.nixlore.dev>
In-Reply-To: <37068@nixpkgs.nixlore.dev>
References: <37068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37068#issuecomment-373302509
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37068&attempt_id=78f06b8e-1ab2-40e5-bb58-5441b19a40d6)

Attempted: eflite, flite, speech-tools

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/84sfbmjmbsqgjasfcnaw36l5rp4x5p87-speech_tools-2.5.0
/nix/store/84sfbmjmbsqgjasfcnaw36l5rp4x5p87-speech_tools-2.5.0/bin/resynth: interpreter directive changed from "/bin/sh -eu" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh -eu"
/nix/store/84sfbmjmbsqgjasfcnaw36l5rp4x5p87-speech_tools-2.5.0/bin/make_wagon_desc: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/84sfbmjmbsqgjasfcnaw36l5rp4x5p87-speech_tools-2.5.0/bin/est_program: interpreter directive changed from " /bin/sh -eu" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh -eu"
/nix/store/84sfbmjmbsqgjasfcnaw36l5rp4x5p87-speech_tools-2.5.0/bin/est_gdb: interpreter directive changed from "/bin/sh -eux" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh -eux"
/nix/store/84sfbmjmbsqgjasfcnaw36l5rp4x5p87-speech_tools-2.5.0/bin/est_examples: interpreter directive changed from " /bin/sh -eu" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh -eu"
checking for references to /build in /nix/store/84sfbmjmbsqgjasfcnaw36l5rp4x5p87-speech_tools-2.5.0...
/nix/store/60wrfkss8499wvac68gwg11wha4jsmgg-eflite-0.4.1
/nix/store/5a9hs7nlsj6vj2jcwf8g5b9hkm7h23p4-flite-2.1.0
/nix/store/84sfbmjmbsqgjasfcnaw36l5rp4x5p87-speech_tools-2.5.0
```
