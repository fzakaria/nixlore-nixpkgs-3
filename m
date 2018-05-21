From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libidn2: 2.0.4 -> 2.0.5
Date: Mon, 21 May 2018 00:25:37 +0000
Message-ID: <40852.c390524668@nixpkgs.nixlore.dev>
In-Reply-To: <40852@nixpkgs.nixlore.dev>
References: <40852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40852#issuecomment-390524668
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40852&attempt_id=446c8f9c-766e-4ab6-9b42-1c15e565295e)

Attempted: libidn2

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/1v2vgp247zc64s3jra46qjsay2yim1zz-libidn2-2.0.5-info
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/1v2vgp247zc64s3jra46qjsay2yim1zz-libidn2-2.0.5-info
checking for references to /build in /nix/store/1v2vgp247zc64s3jra46qjsay2yim1zz-libidn2-2.0.5-info...
shrinking RPATHs of ELF executables and libraries in /nix/store/c3ciqf9kng6kv88j408ajhmz6ckzy627-libidn2-2.0.5-devdoc
gzipping man pages under /nix/store/c3ciqf9kng6kv88j408ajhmz6ckzy627-libidn2-2.0.5-devdoc/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/c3ciqf9kng6kv88j408ajhmz6ckzy627-libidn2-2.0.5-devdoc
checking for references to /build in /nix/store/c3ciqf9kng6kv88j408ajhmz6ckzy627-libidn2-2.0.5-devdoc...
/nix/store/941s8n16b13l3i4zzb587iywfvkpzwxg-libidn2-2.0.5-bin
```
