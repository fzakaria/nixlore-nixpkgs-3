From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] innoextract: 1.6 -> 1.7
Date: Thu, 14 Jun 2018 12:57:17 +0000
Message-ID: <42008.c397285772@nixpkgs.nixlore.dev>
In-Reply-To: <42008@nixpkgs.nixlore.dev>
References: <42008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42008#issuecomment-397285772
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42008&attempt_id=f9dd2c01-1233-40ef-a566-e43e82734365)

Attempted: innoextract

Partial log (click to expand)
```
-- Installing: /nix/store/xwz5h6cg32nl698gqa8xajimdl5dy3pw-innoextract-1.7/share/man/man1/innoextract.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xwz5h6cg32nl698gqa8xajimdl5dy3pw-innoextract-1.7
shrinking /nix/store/xwz5h6cg32nl698gqa8xajimdl5dy3pw-innoextract-1.7/bin/innoextract
gzipping man pages under /nix/store/xwz5h6cg32nl698gqa8xajimdl5dy3pw-innoextract-1.7/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xwz5h6cg32nl698gqa8xajimdl5dy3pw-innoextract-1.7/bin
patching script interpreter paths in /nix/store/xwz5h6cg32nl698gqa8xajimdl5dy3pw-innoextract-1.7
checking for references to /build in /nix/store/xwz5h6cg32nl698gqa8xajimdl5dy3pw-innoextract-1.7...
/nix/store/xwz5h6cg32nl698gqa8xajimdl5dy3pw-innoextract-1.7
```
