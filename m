From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogs: 0.11.53 -> 0.11.66
Date: Thu, 20 Sep 2018 22:51:08 +0000
Message-ID: <47073.c423359431@nixpkgs.nixlore.dev>
In-Reply-To: <47073@nixpkgs.nixlore.dev>
References: <47073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47073#issuecomment-423359431
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47073&attempt_id=3b3dcc4d-eee4-4c40-b0ff-d04f6157f5b9)

Attempted: gogs

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
shrinking RPATHs of ELF executables and libraries in /nix/store/ilvxrihfdhhx3jfd1bh563hcqbld0gvj-gogs-0.11.66-data
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ilvxrihfdhhx3jfd1bh563hcqbld0gvj-gogs-0.11.66-data
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
checking for references to /build in /nix/store/ilvxrihfdhhx3jfd1bh563hcqbld0gvj-gogs-0.11.66-data...
/nix/store/s3jnlqwwfangd3nav42zgf3kznnglxz7-gogs-0.11.66-bin
```
