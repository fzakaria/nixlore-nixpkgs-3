From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: 2.8.3 -> 2.8.4
Date: Sun, 24 Jun 2018 19:04:24 +0000
Message-ID: <42527.c399779545@nixpkgs.nixlore.dev>
In-Reply-To: <42527@nixpkgs.nixlore.dev>
References: <42527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42527#issuecomment-399779545
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42527&attempt_id=03a28a60-a4cc-4e7a-80ea-8db913ea88b3)

Attempted: audit

Partial log (click to expand)
```
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gsbyzjsfs5by5ssh0miwviq42as5w95b-audit-2.8.4/lib
patching script interpreter paths in /nix/store/gsbyzjsfs5by5ssh0miwviq42as5w95b-audit-2.8.4
/nix/store/gsbyzjsfs5by5ssh0miwviq42as5w95b-audit-2.8.4/etc/rc.d/init.d/auditd: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/gsbyzjsfs5by5ssh0miwviq42as5w95b-audit-2.8.4...
shrinking RPATHs of ELF executables and libraries in /nix/store/7qm345n241ykxba8il8j7zc98dx3ffnq-audit-2.8.4-man
gzipping man pages under /nix/store/7qm345n241ykxba8il8j7zc98dx3ffnq-audit-2.8.4-man/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/7qm345n241ykxba8il8j7zc98dx3ffnq-audit-2.8.4-man
checking for references to /build in /nix/store/7qm345n241ykxba8il8j7zc98dx3ffnq-audit-2.8.4-man...
```
