From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfilezilla: 0.12.1 -> 0.12.2
Date: Fri, 11 May 2018 13:40:38 +0000
Message-ID: <40347.c388366706@nixpkgs.nixlore.dev>
In-Reply-To: <40347@nixpkgs.nixlore.dev>
References: <40347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40347#issuecomment-388366706
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40347&attempt_id=c9349f31-2542-4399-b113-814a6ebef4a8)

Attempted: libfilezilla

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/libfilezilla-0.12.2/tests'
make[1]: Leaving directory '/build/libfilezilla-0.12.2/tests'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1a0qm1j932zsiysy0hjhs8fvg3hsq6cf-libfilezilla-0.12.2
shrinking /nix/store/1a0qm1j932zsiysy0hjhs8fvg3hsq6cf-libfilezilla-0.12.2/lib/libfilezilla.so.0.0.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1a0qm1j932zsiysy0hjhs8fvg3hsq6cf-libfilezilla-0.12.2/lib
patching script interpreter paths in /nix/store/1a0qm1j932zsiysy0hjhs8fvg3hsq6cf-libfilezilla-0.12.2
checking for references to /build in /nix/store/1a0qm1j932zsiysy0hjhs8fvg3hsq6cf-libfilezilla-0.12.2...
```
