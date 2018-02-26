From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: 1.43.8 -> 1.43.9
Date: Mon, 26 Feb 2018 06:06:31 +0000
Message-ID: <35624.c368400055@nixpkgs.nixlore.dev>
In-Reply-To: <35624@nixpkgs.nixlore.dev>
References: <35624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35624#issuecomment-368400055
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35624&attempt_id=36334252-84fd-4c1c-add5-a57efb1c0791)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/nfgicfg6ifglrlq7j2jp5ryl7jwsb267-e2fsprogs-1.43.9-man
gzipping man pages under /nix/store/nfgicfg6ifglrlq7j2jp5ryl7jwsb267-e2fsprogs-1.43.9-man/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/nfgicfg6ifglrlq7j2jp5ryl7jwsb267-e2fsprogs-1.43.9-man
checking for references to /tmp/nix-build-e2fsprogs-1.43.9.drv-0 in /nix/store/nfgicfg6ifglrlq7j2jp5ryl7jwsb267-e2fsprogs-1.43.9-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/7aamzsn9r4facvh5kcla7b0lpjqgg82x-e2fsprogs-1.43.9-info
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/7aamzsn9r4facvh5kcla7b0lpjqgg82x-e2fsprogs-1.43.9-info
checking for references to /tmp/nix-build-e2fsprogs-1.43.9.drv-0 in /nix/store/7aamzsn9r4facvh5kcla7b0lpjqgg82x-e2fsprogs-1.43.9-info...
/nix/store/fl7n7l6qww82jx6ldqb5j01s2gii5civ-e2fsprogs-1.43.9-bin
```
