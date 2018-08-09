From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subversion: default to subversion_1_10
Date: Thu, 09 Aug 2018 03:19:52 +0000
Message-ID: <44800.c411623811@nixpkgs.nixlore.dev>
In-Reply-To: <44800@nixpkgs.nixlore.dev>
References: <44800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44800#issuecomment-411623811
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44800&attempt_id=40a854ad-5575-4b6d-8e23-437a3f19029f)

Attempted: subversion

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/h7zj207lh82ffzs6h60dqbkhf150829w-subversion-1.10.2-dev
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/h7zj207lh82ffzs6h60dqbkhf150829w-subversion-1.10.2-dev
checking for references to /build in /nix/store/h7zj207lh82ffzs6h60dqbkhf150829w-subversion-1.10.2-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/x60dswh510z6ngmmadm6hkqsf61cw7n1-subversion-1.10.2-man
gzipping man pages under /nix/store/x60dswh510z6ngmmadm6hkqsf61cw7n1-subversion-1.10.2-man/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/x60dswh510z6ngmmadm6hkqsf61cw7n1-subversion-1.10.2-man
checking for references to /build in /nix/store/x60dswh510z6ngmmadm6hkqsf61cw7n1-subversion-1.10.2-man...
/nix/store/7c88nvaam70sgnpcnsgkwc93qh7fki3j-subversion-1.10.2
```
