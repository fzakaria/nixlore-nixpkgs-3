From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sedutil: init at 1.15.1 and corresponding nixos module
Date: Wed, 16 May 2018 05:21:25 +0000
Message-ID: <40581.c389397697@nixpkgs.nixlore.dev>
In-Reply-To: <40581@nixpkgs.nixlore.dev>
References: <40581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40581#issuecomment-389397697
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40581&attempt_id=774f74eb-d6ae-4c3e-8a2e-64ae1aac208a)

Attempted: sedutil

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/czbb03w33j3gw7fi4a97cvccfpr2j8md-sedutil-1.15.1
shrinking /nix/store/czbb03w33j3gw7fi4a97cvccfpr2j8md-sedutil-1.15.1/sbin/linuxpba
shrinking /nix/store/czbb03w33j3gw7fi4a97cvccfpr2j8md-sedutil-1.15.1/sbin/sedutil-cli
gzipping man pages under /nix/store/czbb03w33j3gw7fi4a97cvccfpr2j8md-sedutil-1.15.1/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/czbb03w33j3gw7fi4a97cvccfpr2j8md-sedutil-1.15.1/sbin
patching script interpreter paths in /nix/store/czbb03w33j3gw7fi4a97cvccfpr2j8md-sedutil-1.15.1
checking for references to /build in /nix/store/czbb03w33j3gw7fi4a97cvccfpr2j8md-sedutil-1.15.1...
moving /nix/store/czbb03w33j3gw7fi4a97cvccfpr2j8md-sedutil-1.15.1/sbin/* to /nix/store/czbb03w33j3gw7fi4a97cvccfpr2j8md-sedutil-1.15.1/bin
/nix/store/czbb03w33j3gw7fi4a97cvccfpr2j8md-sedutil-1.15.1
```
