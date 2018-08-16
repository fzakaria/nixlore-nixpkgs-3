From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pakcs: 2.0.2-b7 -> 2.0.2-b9
Date: Thu, 16 Aug 2018 20:00:51 +0000
Message-ID: <45118.c413667138@nixpkgs.nixlore.dev>
In-Reply-To: <45118@nixpkgs.nixlore.dev>
References: <45118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45118#issuecomment-413667138
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45118&attempt_id=094bdfab-ab3a-4fb1-828e-f85b48f99e07)

Attempted: pakcs

Partial log (click to expand)
```
/nix/store/1wrb5x16ad5b24j5a7srb4a25r5dxmkb-pakcs-2.0.2/pakcs/bin/pakcs-makecgi: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/1wrb5x16ad5b24j5a7srb4a25r5dxmkb-pakcs-2.0.2/pakcs/bin/.pakcs-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/1wrb5x16ad5b24j5a7srb4a25r5dxmkb-pakcs-2.0.2/pakcs/bin/pakcs-fcypp: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/1wrb5x16ad5b24j5a7srb4a25r5dxmkb-pakcs-2.0.2/pakcs/bin/cleancurry: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/1wrb5x16ad5b24j5a7srb4a25r5dxmkb-pakcs-2.0.2/pakcs/src/pakcs: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/1wrb5x16ad5b24j5a7srb4a25r5dxmkb-pakcs-2.0.2/pakcs/testsuite/test.sh: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/1wrb5x16ad5b24j5a7srb4a25r5dxmkb-pakcs-2.0.2/pakcs/lib/test.sh: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/1wrb5x16ad5b24j5a7srb4a25r5dxmkb-pakcs-2.0.2/pakcs/examples/test.sh: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/1wrb5x16ad5b24j5a7srb4a25r5dxmkb-pakcs-2.0.2...
/nix/store/1wrb5x16ad5b24j5a7srb4a25r5dxmkb-pakcs-2.0.2
```
