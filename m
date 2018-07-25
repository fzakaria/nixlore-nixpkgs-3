From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eot_utilities: change platforms to unix
Date: Wed, 25 Jul 2018 19:22:23 +0000
Message-ID: <44071.c407866658@nixpkgs.nixlore.dev>
In-Reply-To: <44071@nixpkgs.nixlore.dev>
References: <44071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44071#issuecomment-407866658
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44071&attempt_id=278994bb-701d-4215-9937-12659098e6f7)

Attempted: eot_utilities

Partial log (click to expand)
```
  /nix/store/qm5zn979n56z1vwhf3wh1r7zkw6z581j-coreutils-8.29/bin/install -c mkeot eotinfo '/nix/store/asi20xcj02q4gsi8p59fbv7nrg2qcky8-eot_utilities-1.1/bin'
test -z "/nix/store/asi20xcj02q4gsi8p59fbv7nrg2qcky8-eot_utilities-1.1/share/man/man1" || /nix/store/qm5zn979n56z1vwhf3wh1r7zkw6z581j-coreutils-8.29/bin/mkdir -p "/nix/store/asi20xcj02q4gsi8p59fbv7nrg2qcky8-eot_utilities-1.1/share/man/man1"
 /nix/store/qm5zn979n56z1vwhf3wh1r7zkw6z581j-coreutils-8.29/bin/install -c -m 644 mkeot.1 eotinfo.1 '/nix/store/asi20xcj02q4gsi8p59fbv7nrg2qcky8-eot_utilities-1.1/share/man/man1'
make[1]: Leaving directory '/private/tmp/nix-build-eot_utilities-1.1.drv-0/eot-utilities-1.1'
post-installation fixup
gzipping man pages under /nix/store/asi20xcj02q4gsi8p59fbv7nrg2qcky8-eot_utilities-1.1/share/man/
strip is /nix/store/sixx1lfy97125f6hxymbwn64cb8z62p3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/asi20xcj02q4gsi8p59fbv7nrg2qcky8-eot_utilities-1.1/bin
patching script interpreter paths in /nix/store/asi20xcj02q4gsi8p59fbv7nrg2qcky8-eot_utilities-1.1
/nix/store/asi20xcj02q4gsi8p59fbv7nrg2qcky8-eot_utilities-1.1
```
