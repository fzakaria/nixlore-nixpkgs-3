From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmng: 2.0.2 -> 2.0.3
Date: Tue, 27 Feb 2018 16:40:25 +0000
Message-ID: <35788.c368942166@nixpkgs.nixlore.dev>
In-Reply-To: <35788@nixpkgs.nixlore.dev>
References: <35788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35788#issuecomment-368942166
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35788&attempt_id=39b26e27-956e-4ee7-85df-0a803ef36a1f)

Partial log (click to expand)
```
strip is /nix/store/ki5nz16mh8h8qngsxi6wfr38ifzi064i-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/i09wkxpc12cfjkma1z242g6f0g9dzaq8-libmng-2.0.3-dev/lib 
patching script interpreter paths in /nix/store/i09wkxpc12cfjkma1z242g6f0g9dzaq8-libmng-2.0.3-dev
checking for references to /tmp/nix-build-libmng-2.0.3.drv-0 in /nix/store/i09wkxpc12cfjkma1z242g6f0g9dzaq8-libmng-2.0.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/xpcyh1il2r535sgzc2jvvycjgp0i9iwh-libmng-2.0.3-devdoc
gzipping man pages under /nix/store/xpcyh1il2r535sgzc2jvvycjgp0i9iwh-libmng-2.0.3-devdoc/share/man/
strip is /nix/store/ki5nz16mh8h8qngsxi6wfr38ifzi064i-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/xpcyh1il2r535sgzc2jvvycjgp0i9iwh-libmng-2.0.3-devdoc
checking for references to /tmp/nix-build-libmng-2.0.3.drv-0 in /nix/store/xpcyh1il2r535sgzc2jvvycjgp0i9iwh-libmng-2.0.3-devdoc...
/nix/store/w6p3wkwmfwvndwyj5zd67gydqpya7xr9-libmng-2.0.3
```
