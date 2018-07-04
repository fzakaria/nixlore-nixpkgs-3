From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shared-mime-info: 1.9 -> 1.10
Date: Wed, 04 Jul 2018 12:19:53 +0000
Message-ID: <42948.c402462501@nixpkgs.nixlore.dev>
In-Reply-To: <42948@nixpkgs.nixlore.dev>
References: <42948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42948#issuecomment-402462501
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42948&attempt_id=9ff63422-eccd-4d4e-b05f-eef25ba55e86)

Attempted: shared-mime-info

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qqzaq4a212yxq963cjnrg2856i1pdv2j-shared-mime-info-1.10
shrinking /nix/store/qqzaq4a212yxq963cjnrg2856i1pdv2j-shared-mime-info-1.10/bin/update-mime-database
gzipping man pages under /nix/store/qqzaq4a212yxq963cjnrg2856i1pdv2j-shared-mime-info-1.10/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qqzaq4a212yxq963cjnrg2856i1pdv2j-shared-mime-info-1.10/bin
patching script interpreter paths in /nix/store/qqzaq4a212yxq963cjnrg2856i1pdv2j-shared-mime-info-1.10
checking for references to /build in /nix/store/qqzaq4a212yxq963cjnrg2856i1pdv2j-shared-mime-info-1.10...
/nix/store/qqzaq4a212yxq963cjnrg2856i1pdv2j-shared-mime-info-1.10
```
