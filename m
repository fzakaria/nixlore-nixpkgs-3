From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zafiro-icons: init at 0.7.2
Date: Tue, 20 Nov 2018 16:01:46 +0000
Message-ID: <50844.c440326284@nixpkgs.nixlore.dev>
In-Reply-To: <50844@nixpkgs.nixlore.dev>
References: <50844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50844#issuecomment-440326284
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50844&attempt_id=826e4e0b-83da-4a0c-a926-0fa80b5571ba)

Attempted: zafiro-icons

Partial log (click to expand)
```
glibPreInstallPhase
installing
gtk-update-icon-cache: Cache file created successfully.
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sxm9y1di05adffk2sssph7m9farfm77a-zafiro-icons-0.7.2
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/sxm9y1di05adffk2sssph7m9farfm77a-zafiro-icons-0.7.2
checking for references to /build in /nix/store/sxm9y1di05adffk2sssph7m9farfm77a-zafiro-icons-0.7.2...
/nix/store/sxm9y1di05adffk2sssph7m9farfm77a-zafiro-icons-0.7.2
```
