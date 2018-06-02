From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bulletml: fix build failure due to -Wformat-security
Date: Sat, 02 Jun 2018 08:42:12 +0000
Message-ID: <41387.c394070593@nixpkgs.nixlore.dev>
In-Reply-To: <41387@nixpkgs.nixlore.dev>
References: <41387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41387#issuecomment-394070593
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41387&attempt_id=0a9cb491-55d7-482e-ba56-8088a11546cc)

Attempted: bulletml

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xvrw0jghmj2flv97qsyipjdzhardinnx-bulletml-0.0.6
shrinking /nix/store/xvrw0jghmj2flv97qsyipjdzhardinnx-bulletml-0.0.6/lib/libbulletml.so.0d2.0
shrinking /nix/store/xvrw0jghmj2flv97qsyipjdzhardinnx-bulletml-0.0.6/lib/libbulletml.so.0d2
shrinking /nix/store/xvrw0jghmj2flv97qsyipjdzhardinnx-bulletml-0.0.6/lib/libbulletml.so
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xvrw0jghmj2flv97qsyipjdzhardinnx-bulletml-0.0.6/lib
patching script interpreter paths in /nix/store/xvrw0jghmj2flv97qsyipjdzhardinnx-bulletml-0.0.6
checking for references to /build in /nix/store/xvrw0jghmj2flv97qsyipjdzhardinnx-bulletml-0.0.6...
/nix/store/xvrw0jghmj2flv97qsyipjdzhardinnx-bulletml-0.0.6
```
