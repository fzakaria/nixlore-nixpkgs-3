From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gosmore: fix build with gcc7
Date: Tue, 27 Mar 2018 21:35:49 +0000
Message-ID: <37938.c376683748@nixpkgs.nixlore.dev>
In-Reply-To: <37938@nixpkgs.nixlore.dev>
References: <37938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37938#issuecomment-376683748
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37938&attempt_id=b416e1b8-76c1-4149-bcd0-0e949e78fa5b)

Attempted: gosmore

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/cx632bk9mssyydddhazvq60dr5f21vqw-gosmore-r31801
shrinking /nix/store/cx632bk9mssyydddhazvq60dr5f21vqw-gosmore-r31801/bin/gosmore
gzipping man pages under /nix/store/cx632bk9mssyydddhazvq60dr5f21vqw-gosmore-r31801/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cx632bk9mssyydddhazvq60dr5f21vqw-gosmore-r31801/bin
patching script interpreter paths in /nix/store/cx632bk9mssyydddhazvq60dr5f21vqw-gosmore-r31801
head: write error: Broken pipe
head: write error: Broken pipe
checking for references to /build in /nix/store/cx632bk9mssyydddhazvq60dr5f21vqw-gosmore-r31801...
/nix/store/cx632bk9mssyydddhazvq60dr5f21vqw-gosmore-r31801
```
