From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jmol: 14.29.19 -> 14.29.22
Date: Thu, 20 Sep 2018 19:43:42 +0000
Message-ID: <47043.c423308655@nixpkgs.nixlore.dev>
In-Reply-To: <47043@nixpkgs.nixlore.dev>
References: <47043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47043#issuecomment-423308655
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47043&attempt_id=4ac0fe8c-58bc-414b-97a9-ce341360f776)

Attempted: jmol

Partial log (click to expand)
```
  inflating: /nix/store/iz4l7yax88bwsi7x9w8gk2ys132nirss-jmol-14.29.22/share/jsmol/validation.htm
  inflating: /nix/store/iz4l7yax88bwsi7x9w8gk2ys132nirss-jmol-14.29.22/share/jsmol/vibrate.htm
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/iz4l7yax88bwsi7x9w8gk2ys132nirss-jmol-14.29.22
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iz4l7yax88bwsi7x9w8gk2ys132nirss-jmol-14.29.22/bin
patching script interpreter paths in /nix/store/iz4l7yax88bwsi7x9w8gk2ys132nirss-jmol-14.29.22
/nix/store/iz4l7yax88bwsi7x9w8gk2ys132nirss-jmol-14.29.22/share/jmol/jmol.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/iz4l7yax88bwsi7x9w8gk2ys132nirss-jmol-14.29.22/bin/jmol: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/iz4l7yax88bwsi7x9w8gk2ys132nirss-jmol-14.29.22...
```
