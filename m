From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fossil: 2.5 -> 2.6
Date: Mon, 07 May 2018 11:54:22 +0000
Message-ID: <40109.c387041669@nixpkgs.nixlore.dev>
In-Reply-To: <40109@nixpkgs.nixlore.dev>
References: <40109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40109#issuecomment-387041669
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40109&attempt_id=44924270-86c4-4b39-87c3-9d8bbca747b4)

Attempted: fossil

Partial log (click to expand)
```
mkdir -p /nix/store/11dmr4hwhysi2r3y6zgbwcd1dj50dlzg-fossil-2.6/bin
mv fossil /nix/store/11dmr4hwhysi2r3y6zgbwcd1dj50dlzg-fossil-2.6/bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/11dmr4hwhysi2r3y6zgbwcd1dj50dlzg-fossil-2.6
shrinking /nix/store/11dmr4hwhysi2r3y6zgbwcd1dj50dlzg-fossil-2.6/bin/fossil
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/11dmr4hwhysi2r3y6zgbwcd1dj50dlzg-fossil-2.6/bin
patching script interpreter paths in /nix/store/11dmr4hwhysi2r3y6zgbwcd1dj50dlzg-fossil-2.6
checking for references to /build in /nix/store/11dmr4hwhysi2r3y6zgbwcd1dj50dlzg-fossil-2.6...
/nix/store/11dmr4hwhysi2r3y6zgbwcd1dj50dlzg-fossil-2.6
```
