From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isocodes: 3.74 -> 3.79
Date: Fri, 30 Mar 2018 00:15:42 +0000
Message-ID: <38090.c377410004@nixpkgs.nixlore.dev>
In-Reply-To: <38090@nixpkgs.nixlore.dev>
References: <38090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38090#issuecomment-377410004
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38090&attempt_id=fdf3b0b3-6892-4944-bcdf-f7719f769dd3)

Attempted: isocodes

Partial log (click to expand)
```
 /nix/store/c8bwnx988ckbw2igggv41s1mbd0v743m-coreutils-8.29/bin/mkdir -p '/nix/store/11c5pz4mipz9a4vzhp9jk0pkbn6riamh-iso-codes-3.79/share/pkgconfig'
 /nix/store/c8bwnx988ckbw2igggv41s1mbd0v743m-coreutils-8.29/bin/install -c -m 644 iso-codes.pc '/nix/store/11c5pz4mipz9a4vzhp9jk0pkbn6riamh-iso-codes-3.79/share/pkgconfig'
make[2]: Leaving directory '/build/iso-codes-3.79'
make[1]: Leaving directory '/build/iso-codes-3.79'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/11c5pz4mipz9a4vzhp9jk0pkbn6riamh-iso-codes-3.79
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/11c5pz4mipz9a4vzhp9jk0pkbn6riamh-iso-codes-3.79
checking for references to /build in /nix/store/11c5pz4mipz9a4vzhp9jk0pkbn6riamh-iso-codes-3.79...
/nix/store/11c5pz4mipz9a4vzhp9jk0pkbn6riamh-iso-codes-3.79
```
