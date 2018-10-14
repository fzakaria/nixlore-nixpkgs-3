From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cozy-audiobooks: init at 0.6.3
Date: Sun, 14 Oct 2018 00:34:48 +0000
Message-ID: <47631.c429586636@nixpkgs.nixlore.dev>
In-Reply-To: <47631@nixpkgs.nixlore.dev>
References: <47631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47631#issuecomment-429586636
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47631&attempt_id=8f7cf340-a141-4ead-9269-a14b34e59772)

Attempted: cozy

Partial log (click to expand)
```
post-installation fixup
Wrapping program /nix/store/cjh1b72q8rl4dzhg97ngjvzq7zw1zps1-cozy-0.6.3/bin/com.github.geigi.cozy
Wrapping program /nix/store/cjh1b72q8rl4dzhg97ngjvzq7zw1zps1-cozy-0.6.3/bin/cozy
shrinking RPATHs of ELF executables and libraries in /nix/store/cjh1b72q8rl4dzhg97ngjvzq7zw1zps1-cozy-0.6.3
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cjh1b72q8rl4dzhg97ngjvzq7zw1zps1-cozy-0.6.3/lib  /nix/store/cjh1b72q8rl4dzhg97ngjvzq7zw1zps1-cozy-0.6.3/bin
patching script interpreter paths in /nix/store/cjh1b72q8rl4dzhg97ngjvzq7zw1zps1-cozy-0.6.3
checking for references to /build in /nix/store/cjh1b72q8rl4dzhg97ngjvzq7zw1zps1-cozy-0.6.3...
wrapping `/nix/store/cjh1b72q8rl4dzhg97ngjvzq7zw1zps1-cozy-0.6.3/bin/.com.github.geigi.cozy-wrapped'...
/nix/store/cjh1b72q8rl4dzhg97ngjvzq7zw1zps1-cozy-0.6.3
```
