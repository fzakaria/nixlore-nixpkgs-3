From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] languagetool: 4.2 -> 4.3
Date: Wed, 03 Oct 2018 16:57:52 +0000
Message-ID: <47777.c426714519@nixpkgs.nixlore.dev>
In-Reply-To: <47777@nixpkgs.nixlore.dev>
References: <47777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47777#issuecomment-426714519
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47777&attempt_id=94242412-73fe-4eee-b36d-20ff4f7d32f4)

Attempted: languagetool

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0689yjgm0hscgm50x3ai1sv2jhy4vzm1-LanguageTool-4.3
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0689yjgm0hscgm50x3ai1sv2jhy4vzm1-LanguageTool-4.3/bin
patching script interpreter paths in /nix/store/0689yjgm0hscgm50x3ai1sv2jhy4vzm1-LanguageTool-4.3
/nix/store/0689yjgm0hscgm50x3ai1sv2jhy4vzm1-LanguageTool-4.3/share/testrules.sh: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/0689yjgm0hscgm50x3ai1sv2jhy4vzm1-LanguageTool-4.3...
/nix/store/0689yjgm0hscgm50x3ai1sv2jhy4vzm1-LanguageTool-4.3
```
