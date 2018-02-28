From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pagemon: 0.01.10 -> 0.01.12
Date: Wed, 28 Feb 2018 02:41:48 +0000
Message-ID: <35947.c369102077@nixpkgs.nixlore.dev>
In-Reply-To: <35947@nixpkgs.nixlore.dev>
References: <35947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35947#issuecomment-369102077
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35947&attempt_id=264aff55-c1ad-47cf-ac37-bfd12c6c2f08)

Partial log (click to expand)
```
cp pagemon.8.gz /nix/store/kayj1xp8j8dd280y98rajpmqh0sgmg8n-pagemon-0.01.12/share/man/man8
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kayj1xp8j8dd280y98rajpmqh0sgmg8n-pagemon-0.01.12
shrinking /nix/store/kayj1xp8j8dd280y98rajpmqh0sgmg8n-pagemon-0.01.12/bin/pagemon
gzipping man pages under /nix/store/kayj1xp8j8dd280y98rajpmqh0sgmg8n-pagemon-0.01.12/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kayj1xp8j8dd280y98rajpmqh0sgmg8n-pagemon-0.01.12/bin 
patching script interpreter paths in /nix/store/kayj1xp8j8dd280y98rajpmqh0sgmg8n-pagemon-0.01.12
checking for references to /tmp/nix-build-pagemon-0.01.12.drv-0 in /nix/store/kayj1xp8j8dd280y98rajpmqh0sgmg8n-pagemon-0.01.12...
/nix/store/kayj1xp8j8dd280y98rajpmqh0sgmg8n-pagemon-0.01.12
```
