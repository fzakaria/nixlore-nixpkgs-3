From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-bridge: 1.0.5-1 -> 1.0.6-1
Date: Sun, 12 Aug 2018 22:29:00 +0000
Message-ID: <44950.c412376310@nixpkgs.nixlore.dev>
In-Reply-To: <44950@nixpkgs.nixlore.dev>
References: <44950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44950#issuecomment-412376310
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44950&attempt_id=82564376-c0a0-4d56-a965-fab3cd086c60)

Attempted: protonmail-bridge

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jfsljwash10xj9fhb7jyy91375kclcjc-protonmail-bridge-1.0.6-1
shrinking /nix/store/jfsljwash10xj9fhb7jyy91375kclcjc-protonmail-bridge-1.0.6-1/lib/Desktop-Bridge
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jfsljwash10xj9fhb7jyy91375kclcjc-protonmail-bridge-1.0.6-1/lib  /nix/store/jfsljwash10xj9fhb7jyy91375kclcjc-protonmail-bridge-1.0.6-1/bin
patching script interpreter paths in /nix/store/jfsljwash10xj9fhb7jyy91375kclcjc-protonmail-bridge-1.0.6-1
/nix/store/jfsljwash10xj9fhb7jyy91375kclcjc-protonmail-bridge-1.0.6-1/lib/Desktop-Bridge.sh: interpreter directive changed from "/bin/bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/jfsljwash10xj9fhb7jyy91375kclcjc-protonmail-bridge-1.0.6-1...
/nix/store/jfsljwash10xj9fhb7jyy91375kclcjc-protonmail-bridge-1.0.6-1
```
