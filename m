From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atom: 1.31.0 -> 1.31.2
Date: Tue, 09 Oct 2018 17:59:01 +0000
Message-ID: <48111.c428289793@nixpkgs.nixlore.dev>
In-Reply-To: <48111@nixpkgs.nixlore.dev>
References: <48111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48111#issuecomment-428289793
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48111&attempt_id=0d60ed4f-5678-4e11-8e80-33b99c10c24e)

Attempted: atom

Partial log (click to expand)
```
/nix/store/rwkj8pl1j0bcw2aaqjfkjxjmy3r30xs1-atom-1.31.2/share/atom/resources/app.asar.unpacked/node_modules/dugite/git/share/git-core/templates/hooks/prepare-commit-msg.sample: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/rwkj8pl1j0bcw2aaqjfkjxjmy3r30xs1-atom-1.31.2/share/atom/resources/app.asar.unpacked/node_modules/github/bin/gpg-wrapper.sh: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/rwkj8pl1j0bcw2aaqjfkjxjmy3r30xs1-atom-1.31.2/share/atom/resources/app.asar.unpacked/node_modules/github/bin/linux-ssh-wrapper.sh: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/rwkj8pl1j0bcw2aaqjfkjxjmy3r30xs1-atom-1.31.2/share/atom/resources/app.asar.unpacked/node_modules/github/bin/git-credential-atom.sh: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/rwkj8pl1j0bcw2aaqjfkjxjmy3r30xs1-atom-1.31.2/share/atom/resources/app.asar.unpacked/node_modules/github/bin/git-askpass-atom.sh: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/rwkj8pl1j0bcw2aaqjfkjxjmy3r30xs1-atom-1.31.2...
cannot find section .dynamic
file /nix/store/rwkj8pl1j0bcw2aaqjfkjxjmy3r30xs1-atom-1.31.2/share/atom/atom had a PT_GNU_STACK program header, converted
file /nix/store/rwkj8pl1j0bcw2aaqjfkjxjmy3r30xs1-atom-1.31.2/share/atom/resources/app/apm/bin/node had a PT_GNU_STACK program header, converted
/nix/store/rwkj8pl1j0bcw2aaqjfkjxjmy3r30xs1-atom-1.31.2
```
