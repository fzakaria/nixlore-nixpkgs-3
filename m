From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono-addins: fix build
Date: Sat, 08 Sep 2018 06:03:49 +0000
Message-ID: <46354.c419616273@nixpkgs.nixlore.dev>
In-Reply-To: <46354@nixpkgs.nixlore.dev>
References: <46354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46354#issuecomment-419616273
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46354&attempt_id=6b1e9fe8-8d36-4c35-99f1-66ec5d8fd646)

Attempted: mono-addins

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m4a5ydiwdihgx0yjzq5riix4ybh2g465-mono-addins-1.2
gzipping man pages under /nix/store/m4a5ydiwdihgx0yjzq5riix4ybh2g465-mono-addins-1.2/share/man/
patching script interpreter paths in /nix/store/m4a5ydiwdihgx0yjzq5riix4ybh2g465-mono-addins-1.2
/nix/store/m4a5ydiwdihgx0yjzq5riix4ybh2g465-mono-addins-1.2/bin/mautil: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/m4a5ydiwdihgx0yjzq5riix4ybh2g465-mono-addins-1.2...
/nix/store/m4a5ydiwdihgx0yjzq5riix4ybh2g465-mono-addins-1.2
```
