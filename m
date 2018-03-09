From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gssdp: 1.0.1 -> 1.0.2
Date: Fri, 09 Mar 2018 00:44:32 +0000
Message-ID: <36587.c371675231@nixpkgs.nixlore.dev>
In-Reply-To: <36587@nixpkgs.nixlore.dev>
References: <36587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36587#issuecomment-371675231
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36587&attempt_id=f439fd66-429a-4a42-9ba4-dae7c5644d31)

Partial log (click to expand)
```
post-installation fixup
Removing /nix/store/dyf9dj8j9nlhh3kv4zvg6aj85hw5k42n-gssdp-1.0.2/share/gtk-doc
rmdir: failed to remove '/nix/store/dyf9dj8j9nlhh3kv4zvg6aj85hw5k42n-gssdp-1.0.2/share': Directory not empty
shrinking RPATHs of ELF executables and libraries in /nix/store/dyf9dj8j9nlhh3kv4zvg6aj85hw5k42n-gssdp-1.0.2
shrinking /nix/store/dyf9dj8j9nlhh3kv4zvg6aj85hw5k42n-gssdp-1.0.2/lib/libgssdp-1.0.so.3.0.1
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dyf9dj8j9nlhh3kv4zvg6aj85hw5k42n-gssdp-1.0.2/lib 
patching script interpreter paths in /nix/store/dyf9dj8j9nlhh3kv4zvg6aj85hw5k42n-gssdp-1.0.2
checking for references to /tmp/nix-build-gssdp-1.0.2.drv-0 in /nix/store/dyf9dj8j9nlhh3kv4zvg6aj85hw5k42n-gssdp-1.0.2...
/nix/store/dyf9dj8j9nlhh3kv4zvg6aj85hw5k42n-gssdp-1.0.2
```
