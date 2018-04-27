From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blobfuse: init at 1.0.1-RC-Preview
Date: Fri, 27 Apr 2018 22:32:17 +0000
Message-ID: <39073.c385110617@nixpkgs.nixlore.dev>
In-Reply-To: <39073@nixpkgs.nixlore.dev>
References: <39073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39073#issuecomment-385110617
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39073&attempt_id=74295615-97cd-4dbd-8123-91869d1149c8)

Attempted: blobfuse

Partial log (click to expand)
```
-- Install configuration: "Release"
-- Installing: /nix/store/ybawq4lx25rk7czkxvq8b352gcvdgdsg-blobfuse-1.0.1-RC-Preview/bin/blobfuse
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ybawq4lx25rk7czkxvq8b352gcvdgdsg-blobfuse-1.0.1-RC-Preview
shrinking /nix/store/ybawq4lx25rk7czkxvq8b352gcvdgdsg-blobfuse-1.0.1-RC-Preview/bin/blobfuse
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ybawq4lx25rk7czkxvq8b352gcvdgdsg-blobfuse-1.0.1-RC-Preview/bin
patching script interpreter paths in /nix/store/ybawq4lx25rk7czkxvq8b352gcvdgdsg-blobfuse-1.0.1-RC-Preview
checking for references to /build in /nix/store/ybawq4lx25rk7czkxvq8b352gcvdgdsg-blobfuse-1.0.1-RC-Preview...
/nix/store/ybawq4lx25rk7czkxvq8b352gcvdgdsg-blobfuse-1.0.1-RC-Preview
```
