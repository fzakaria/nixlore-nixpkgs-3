From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openarena: add missing dependency - openal
Date: Thu, 22 Nov 2018 07:43:13 +0000
Message-ID: <50903.c440940340@nixpkgs.nixlore.dev>
In-Reply-To: <50903@nixpkgs.nixlore.dev>
References: <50903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50903#issuecomment-440940340
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50903&attempt_id=fd347fd3-81bf-444b-a168-7ec3a56d2f80)

Attempted: openarena

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/clq6rvdm9ilxlbvn5iwgaq624scsriw7-openarena-0.8.8
shrinking /nix/store/clq6rvdm9ilxlbvn5iwgaq624scsriw7-openarena-0.8.8/openarena-0.8.8/oa_ded.x86_64
shrinking /nix/store/clq6rvdm9ilxlbvn5iwgaq624scsriw7-openarena-0.8.8/openarena-0.8.8/openarena.x86_64
shrinking /nix/store/clq6rvdm9ilxlbvn5iwgaq624scsriw7-openarena-0.8.8/openarena-0.8.8/oa_ded.i386
shrinking /nix/store/clq6rvdm9ilxlbvn5iwgaq624scsriw7-openarena-0.8.8/openarena-0.8.8/openarena.i386
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/clq6rvdm9ilxlbvn5iwgaq624scsriw7-openarena-0.8.8/bin
patching script interpreter paths in /nix/store/clq6rvdm9ilxlbvn5iwgaq624scsriw7-openarena-0.8.8
checking for references to /build in /nix/store/clq6rvdm9ilxlbvn5iwgaq624scsriw7-openarena-0.8.8...
/nix/store/clq6rvdm9ilxlbvn5iwgaq624scsriw7-openarena-0.8.8
```
