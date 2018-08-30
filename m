From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdds: 1.3.1 -> 1.4.1
Date: Thu, 30 Aug 2018 21:37:10 +0000
Message-ID: <45814.c417475118@nixpkgs.nixlore.dev>
In-Reply-To: <45814@nixpkgs.nixlore.dev>
References: <45814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45814#issuecomment-417475118
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45814&attempt_id=790697ad-bbf5-4f6b-8406-fa8a2fc079db)

Attempted: mdds

Partial log (click to expand)
```
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c -m 644 VERSION '/nix/store/a1b8hkmi42hz86qq9vsn811dz5alvbfl-mdds-1.4.1/share/doc/mdds'
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/mkdir -p '/nix/store/a1b8hkmi42hz86qq9vsn811dz5alvbfl-mdds-1.4.1/share/pkgconfig'
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c -m 644 misc/mdds-1.4.pc '/nix/store/a1b8hkmi42hz86qq9vsn811dz5alvbfl-mdds-1.4.1/share/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-mdds-1.4.1.drv-0/mdds-1.4.1'
make[1]: Leaving directory '/private/tmp/nix-build-mdds-1.4.1.drv-0/mdds-1.4.1'
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/a1b8hkmi42hz86qq9vsn811dz5alvbfl-mdds-1.4.1/lib
patching script interpreter paths in /nix/store/a1b8hkmi42hz86qq9vsn811dz5alvbfl-mdds-1.4.1
/nix/store/a1b8hkmi42hz86qq9vsn811dz5alvbfl-mdds-1.4.1
```
