From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmusfm: init at 2018-10-11
Date: Wed, 31 Oct 2018 09:33:46 +0000
Message-ID: <49467.c434619763@nixpkgs.nixlore.dev>
In-Reply-To: <49467@nixpkgs.nixlore.dev>
References: <49467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49467#issuecomment-434619763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49467&attempt_id=f1833723-f224-4d55-af9e-7c4d07d42546)

Attempted: cmusfm

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/haq6cf658xcjdva3hy2vy4rjfpbjsh51-cmusfm-unstable-2018-10-11
shrinking /nix/store/haq6cf658xcjdva3hy2vy4rjfpbjsh51-cmusfm-unstable-2018-10-11/bin/cmusfm
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/haq6cf658xcjdva3hy2vy4rjfpbjsh51-cmusfm-unstable-2018-10-11/bin
patching script interpreter paths in /nix/store/haq6cf658xcjdva3hy2vy4rjfpbjsh51-cmusfm-unstable-2018-10-11
checking for references to /build in /nix/store/haq6cf658xcjdva3hy2vy4rjfpbjsh51-cmusfm-unstable-2018-10-11...
/nix/store/haq6cf658xcjdva3hy2vy4rjfpbjsh51-cmusfm-unstable-2018-10-11
```
