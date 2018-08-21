From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Revert "libvirt: 4.5.0 -> 4.6.0" and attempted fixes
Date: Tue, 21 Aug 2018 20:45:10 +0000
Message-ID: <45440.c414815893@nixpkgs.nixlore.dev>
In-Reply-To: <45440@nixpkgs.nixlore.dev>
References: <45440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45440#issuecomment-414815893
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45440&attempt_id=d83f919b-a057-4cb3-9945-4fc02a5659e7)

Attempted: libvirt

Partial log (click to expand)
```
Removing /nix/store/vv4mpc1kl4zl985r2g4n5y3jda3ca5cz-libvirt-4.5.0/share/gtk-doc
rmdir: failed to remove '/nix/store/vv4mpc1kl4zl985r2g4n5y3jda3ca5cz-libvirt-4.5.0/share': Directory not empty
gzipping man pages under /nix/store/vv4mpc1kl4zl985r2g4n5y3jda3ca5cz-libvirt-4.5.0/share/man/
/nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip is /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip
stripping (with command /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip and flags -S) in /nix/store/vv4mpc1kl4zl985r2g4n5y3jda3ca5cz-libvirt-4.5.0/lib  /nix/store/vv4mpc1kl4zl985r2g4n5y3jda3ca5cz-libvirt-4.5.0/libexec  /nix/store/vv4mpc1kl4zl985r2g4n5y3jda3ca5cz-libvirt-4.5.0/bin  /nix/store/vv4mpc1kl4zl985r2g4n5y3jda3ca5cz-libvirt-4.5.0/sbin
patching script interpreter paths in /nix/store/vv4mpc1kl4zl985r2g4n5y3jda3ca5cz-libvirt-4.5.0
/nix/store/vv4mpc1kl4zl985r2g4n5y3jda3ca5cz-libvirt-4.5.0/bin/virt-xml-validate: interpreter directive changed from "/bin/sh" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/sh"
/nix/store/vv4mpc1kl4zl985r2g4n5y3jda3ca5cz-libvirt-4.5.0/libexec/libvirt-guests.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/sh"
moving /nix/store/vv4mpc1kl4zl985r2g4n5y3jda3ca5cz-libvirt-4.5.0/sbin/* to /nix/store/vv4mpc1kl4zl985r2g4n5y3jda3ca5cz-libvirt-4.5.0/bin
/nix/store/vv4mpc1kl4zl985r2g4n5y3jda3ca5cz-libvirt-4.5.0
```
