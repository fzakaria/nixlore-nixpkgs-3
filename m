From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 3.10.0 -> 4.0.0
Date: Tue, 27 Feb 2018 06:18:11 +0000
Message-ID: <35813.c368759999@nixpkgs.nixlore.dev>
In-Reply-To: <35813@nixpkgs.nixlore.dev>
References: <35813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35813#issuecomment-368759999
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35813&attempt_id=c6ece615-fecc-4fd0-bff5-6ee5c89e2a7e)

Partial log (click to expand)
```
Removing /nix/store/8rhhm9h2jzmiwp8cvfl5wqqh8y9dv9qv-libvirt-4.0.0/share/gtk-doc
rmdir: failed to remove '/nix/store/8rhhm9h2jzmiwp8cvfl5wqqh8y9dv9qv-libvirt-4.0.0/share': Directory not empty
gzipping man pages under /nix/store/8rhhm9h2jzmiwp8cvfl5wqqh8y9dv9qv-libvirt-4.0.0/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8rhhm9h2jzmiwp8cvfl5wqqh8y9dv9qv-libvirt-4.0.0/lib  /nix/store/8rhhm9h2jzmiwp8cvfl5wqqh8y9dv9qv-libvirt-4.0.0/libexec  /nix/store/8rhhm9h2jzmiwp8cvfl5wqqh8y9dv9qv-libvirt-4.0.0/bin  /nix/store/8rhhm9h2jzmiwp8cvfl5wqqh8y9dv9qv-libvirt-4.0.0/sbin
patching script interpreter paths in /nix/store/8rhhm9h2jzmiwp8cvfl5wqqh8y9dv9qv-libvirt-4.0.0
/nix/store/8rhhm9h2jzmiwp8cvfl5wqqh8y9dv9qv-libvirt-4.0.0/bin/virt-xml-validate: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/8rhhm9h2jzmiwp8cvfl5wqqh8y9dv9qv-libvirt-4.0.0/libexec/libvirt-guests.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
moving /nix/store/8rhhm9h2jzmiwp8cvfl5wqqh8y9dv9qv-libvirt-4.0.0/sbin/* to /nix/store/8rhhm9h2jzmiwp8cvfl5wqqh8y9dv9qv-libvirt-4.0.0/bin
/nix/store/8rhhm9h2jzmiwp8cvfl5wqqh8y9dv9qv-libvirt-4.0.0
```
