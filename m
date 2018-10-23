From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.rpm: 4.14.2 -> 4.14.2.1
Date: Tue, 23 Oct 2018 17:53:26 +0000
Message-ID: <48903.c432351899@nixpkgs.nixlore.dev>
In-Reply-To: <48903@nixpkgs.nixlore.dev>
References: <48903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48903#issuecomment-432351899
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48903&attempt_id=aa9f53f5-efb8-4f54-95cc-9e2b4eb828a0)

Attempted: python27Packages.rpm

Partial log (click to expand)
```
/nix/store/9mr7ri5kqp0665rxgg8xaff7w92br5kf-rpm-4.14.2.1/lib/rpm/rpmdb_loadcvt: interpreter directive changed from "/bin/bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/9mr7ri5kqp0665rxgg8xaff7w92br5kf-rpm-4.14.2.1/lib/rpm/script.req: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/9mr7ri5kqp0665rxgg8xaff7w92br5kf-rpm-4.14.2.1/lib/rpm/tgpg: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jyknfawp0ghqc936gspanckq4pn5dz5f-rpm-4.14.2.1-dev/lib
patching script interpreter paths in /nix/store/jyknfawp0ghqc936gspanckq4pn5dz5f-rpm-4.14.2.1-dev
gzipping man pages under /nix/store/6fja2b9hw7mgakkl956i495ldvjgpzki-rpm-4.14.2.1-man/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/6fja2b9hw7mgakkl956i495ldvjgpzki-rpm-4.14.2.1-man
/nix/store/9mr7ri5kqp0665rxgg8xaff7w92br5kf-rpm-4.14.2.1
```
