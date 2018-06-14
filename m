From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libidn: 1.34 -> 1.35
Date: Thu, 14 Jun 2018 11:32:05 +0000
Message-ID: <41998.c397262962@nixpkgs.nixlore.dev>
In-Reply-To: <41998@nixpkgs.nixlore.dev>
References: <41998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41998#issuecomment-397262962
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41998&attempt_id=4a0e7eea-88e8-4583-a35e-48061796f31d)

Attempted: libidn

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/b4kjliq4a9dcrxlmx820vydbn2pn0wxx-libidn-1.35-info
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/b4kjliq4a9dcrxlmx820vydbn2pn0wxx-libidn-1.35-info
checking for references to /build in /nix/store/b4kjliq4a9dcrxlmx820vydbn2pn0wxx-libidn-1.35-info...
shrinking RPATHs of ELF executables and libraries in /nix/store/np0r3ikpb78r0r2bsd10qpj96skb7b55-libidn-1.35-devdoc
gzipping man pages under /nix/store/np0r3ikpb78r0r2bsd10qpj96skb7b55-libidn-1.35-devdoc/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/np0r3ikpb78r0r2bsd10qpj96skb7b55-libidn-1.35-devdoc
checking for references to /build in /nix/store/np0r3ikpb78r0r2bsd10qpj96skb7b55-libidn-1.35-devdoc...
/nix/store/bavzc72x0q1pf41pwpg36pkcq8v9l5n4-libidn-1.35-bin
```
