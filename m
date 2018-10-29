From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fd: 7.1.0 -> 7.2.0
Date: Mon, 29 Oct 2018 13:18:06 +0000
Message-ID: <49391.c433906153@nixpkgs.nixlore.dev>
In-Reply-To: <49391@nixpkgs.nixlore.dev>
References: <49391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49391#issuecomment-433906153
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49391&attempt_id=e8e1e72c-39ce-4cd2-8b63-805dfd0f0b44)

Attempted: fd

Partial log (click to expand)
```
test result: ok. 38 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

installing
post-installation fixup
moving /nix/store/20klpcscx1j6b20fkjp0s9riadn2prhb-fd-7.2.0/man to /nix/store/20klpcscx1j6b20fkjp0s9riadn2prhb-fd-7.2.0/share/man
gzipping man pages under /nix/store/20klpcscx1j6b20fkjp0s9riadn2prhb-fd-7.2.0/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/20klpcscx1j6b20fkjp0s9riadn2prhb-fd-7.2.0/bin
patching script interpreter paths in /nix/store/20klpcscx1j6b20fkjp0s9riadn2prhb-fd-7.2.0
/nix/store/20klpcscx1j6b20fkjp0s9riadn2prhb-fd-7.2.0
```
