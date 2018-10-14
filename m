From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtoxcore: 0.2.3 -> 0.2.8
Date: Sun, 14 Oct 2018 00:28:49 +0000
Message-ID: <48350.c429586393@nixpkgs.nixlore.dev>
In-Reply-To: <48350@nixpkgs.nixlore.dev>
References: <48350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48350#issuecomment-429586393
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48350&attempt_id=6588b48e-94ec-4f89-96fe-b62c41a76326)

Attempted: libtoxcore

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/921ky7p0c7iq2g23gs4ii8gf0hqqc4s5-libtoxcore-0.2.8
shrinking /nix/store/921ky7p0c7iq2g23gs4ii8gf0hqqc4s5-libtoxcore-0.2.8/lib/libtoxcore.so.2.8.0
shrinking /nix/store/921ky7p0c7iq2g23gs4ii8gf0hqqc4s5-libtoxcore-0.2.8/bin/DHT_bootstrap
shrinking /nix/store/921ky7p0c7iq2g23gs4ii8gf0hqqc4s5-libtoxcore-0.2.8/bin/tox-bootstrapd
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/921ky7p0c7iq2g23gs4ii8gf0hqqc4s5-libtoxcore-0.2.8/lib  /nix/store/921ky7p0c7iq2g23gs4ii8gf0hqqc4s5-libtoxcore-0.2.8/bin
patching script interpreter paths in /nix/store/921ky7p0c7iq2g23gs4ii8gf0hqqc4s5-libtoxcore-0.2.8
checking for references to /build in /nix/store/921ky7p0c7iq2g23gs4ii8gf0hqqc4s5-libtoxcore-0.2.8...
/nix/store/921ky7p0c7iq2g23gs4ii8gf0hqqc4s5-libtoxcore-0.2.8
```
