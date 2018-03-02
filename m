From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stubby: init at 0.2.2
Date: Fri, 02 Mar 2018 16:21:45 +0000
Message-ID: <36225.c369971020@nixpkgs.nixlore.dev>
In-Reply-To: <36225@nixpkgs.nixlore.dev>
References: <36225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36225#issuecomment-369971020
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36225&attempt_id=75920885-8556-49fb-a70c-ca5d1572cc95)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-stubby-0.2.2.drv-0/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bcbijy6l0bw2jilwv8zs144rcrlzbhvv-stubby-0.2.2
shrinking /nix/store/bcbijy6l0bw2jilwv8zs144rcrlzbhvv-stubby-0.2.2/bin/stubby
gzipping man pages under /nix/store/bcbijy6l0bw2jilwv8zs144rcrlzbhvv-stubby-0.2.2/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bcbijy6l0bw2jilwv8zs144rcrlzbhvv-stubby-0.2.2/bin 
patching script interpreter paths in /nix/store/bcbijy6l0bw2jilwv8zs144rcrlzbhvv-stubby-0.2.2
checking for references to /tmp/nix-build-stubby-0.2.2.drv-0 in /nix/store/bcbijy6l0bw2jilwv8zs144rcrlzbhvv-stubby-0.2.2...
/nix/store/bcbijy6l0bw2jilwv8zs144rcrlzbhvv-stubby-0.2.2
```
