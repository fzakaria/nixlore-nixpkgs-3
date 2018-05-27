From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.keyrings-alt: 2.3 -> 3.1
Date: Sun, 27 May 2018 16:55:20 +0000
Message-ID: <41140.c392347090@nixpkgs.nixlore.dev>
In-Reply-To: <41140@nixpkgs.nixlore.dev>
References: <41140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41140#issuecomment-392347090
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41140&attempt_id=58c450d3-316b-41c9-a020-5de71011e964)

Attempted: python2.pkgs.keyrings-alt, python3.pkgs.keyrings-alt

Partial log (click to expand)
```
Successfully installed keyrings.alt-3.1
/build/keyrings.alt-3.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d1jd9zda15svwdjkkrgzfp9rjr0ddp5d-python3.6-keyrings.alt-3.1
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d1jd9zda15svwdjkkrgzfp9rjr0ddp5d-python3.6-keyrings.alt-3.1/lib
patching script interpreter paths in /nix/store/d1jd9zda15svwdjkkrgzfp9rjr0ddp5d-python3.6-keyrings.alt-3.1
checking for references to /build in /nix/store/d1jd9zda15svwdjkkrgzfp9rjr0ddp5d-python3.6-keyrings.alt-3.1...
/nix/store/rls9gs6czqwhi1vm6a9kxi9ahkd4acjv-python2.7-keyrings.alt-3.1
/nix/store/d1jd9zda15svwdjkkrgzfp9rjr0ddp5d-python3.6-keyrings.alt-3.1
```
