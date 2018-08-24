From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libyaml: 0.1.7 -> 0.2.1
Date: Fri, 24 Aug 2018 09:11:00 +0000
Message-ID: <45560.c415701332@nixpkgs.nixlore.dev>
In-Reply-To: <45560@nixpkgs.nixlore.dev>
References: <45560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45560#issuecomment-415701332
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45560&attempt_id=5a6e37e1-b30c-4ee1-8efa-3657662bf430)

Attempted: libyaml

Partial log (click to expand)
```
make[2]: Leaving directory '/build/yaml-0.2.1/tests'
make[1]: Leaving directory '/build/yaml-0.2.1/tests'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f77l9nxln2zf6kmkfyls8bjnr6b1ka89-libyaml-0.2.1
shrinking /nix/store/f77l9nxln2zf6kmkfyls8bjnr6b1ka89-libyaml-0.2.1/lib/libyaml-0.so.2.0.5
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f77l9nxln2zf6kmkfyls8bjnr6b1ka89-libyaml-0.2.1/lib
patching script interpreter paths in /nix/store/f77l9nxln2zf6kmkfyls8bjnr6b1ka89-libyaml-0.2.1
checking for references to /build in /nix/store/f77l9nxln2zf6kmkfyls8bjnr6b1ka89-libyaml-0.2.1...
/nix/store/f77l9nxln2zf6kmkfyls8bjnr6b1ka89-libyaml-0.2.1
```
