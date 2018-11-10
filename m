From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doitlive: 4.0.1 -> 4.1.0
Date: Sat, 10 Nov 2018 08:07:31 +0000
Message-ID: <50143.c437566770@nixpkgs.nixlore.dev>
In-Reply-To: <50143@nixpkgs.nixlore.dev>
References: <50143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50143#issuecomment-437566770
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50143&attempt_id=9b683f79-84dc-44be-88fc-fb429daca98b)

Attempted: doitlive

Partial log (click to expand)
```
Successfully installed doitlive-4.1.0
/build/doitlive-4.1.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cj0q0zm662ffllnwis51nvrq7kv3i05d-doitlive-4.1.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cj0q0zm662ffllnwis51nvrq7kv3i05d-doitlive-4.1.0/lib  /nix/store/cj0q0zm662ffllnwis51nvrq7kv3i05d-doitlive-4.1.0/bin
patching script interpreter paths in /nix/store/cj0q0zm662ffllnwis51nvrq7kv3i05d-doitlive-4.1.0
checking for references to /build in /nix/store/cj0q0zm662ffllnwis51nvrq7kv3i05d-doitlive-4.1.0...
wrapping `/nix/store/cj0q0zm662ffllnwis51nvrq7kv3i05d-doitlive-4.1.0/bin/doitlive'...
/nix/store/cj0q0zm662ffllnwis51nvrq7kv3i05d-doitlive-4.1.0
```
