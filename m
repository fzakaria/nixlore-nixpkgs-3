From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: provide debug info, separately, don't disable unwind tables
Date: Fri, 23 Mar 2018 19:01:17 +0000
Message-ID: <37710.c375768087@nixpkgs.nixlore.dev>
In-Reply-To: <37710@nixpkgs.nixlore.dev>
References: <37710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37710#issuecomment-375768087
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37710&attempt_id=60d5afa1-f279-4b98-9b62-93f1cd5fa2af)

Attempted: musl

Partial log (click to expand)
```
wrong ELF type
wrong ELF type
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/1ja50nnh5cihcqwjyl6qapbrmr7srzp8-musl-1.1.19-dev
patching script interpreter paths in /nix/store/1ja50nnh5cihcqwjyl6qapbrmr7srzp8-musl-1.1.19-dev
checking for references to /build in /nix/store/1ja50nnh5cihcqwjyl6qapbrmr7srzp8-musl-1.1.19-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/1330x4phsnsg3nmm0gvwn2gh49hgfjav-musl-1.1.19-debug
patching script interpreter paths in /nix/store/1330x4phsnsg3nmm0gvwn2gh49hgfjav-musl-1.1.19-debug
checking for references to /build in /nix/store/1330x4phsnsg3nmm0gvwn2gh49hgfjav-musl-1.1.19-debug...
/nix/store/6b4gm7g7705jdg1cjbv67c63c34r8rbj-musl-1.1.19
```
