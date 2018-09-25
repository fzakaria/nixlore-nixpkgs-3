From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.23.13 -> 0.23.14
Date: Tue, 25 Sep 2018 10:25:25 +0000
Message-ID: <46220.c424288641@nixpkgs.nixlore.dev>
In-Reply-To: <46220@nixpkgs.nixlore.dev>
References: <46220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46220#issuecomment-424288641
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46220&attempt_id=bdd7af5a-5a70-447e-bb71-508a92431ca3)

Attempted: gnutls

Partial log (click to expand)
```
gzipping man pages under /nix/store/k17i0lzyvmlcdmv14xnil7sxfcj4bv3r-gnutls-3.6.2-man/share/man/
strip is /nix/store/90inw6g600vm645k207j4z0qv4ln1f1g-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/k17i0lzyvmlcdmv14xnil7sxfcj4bv3r-gnutls-3.6.2-man
checking for references to /build in /nix/store/k17i0lzyvmlcdmv14xnil7sxfcj4bv3r-gnutls-3.6.2-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/a86d5lpa4iv85cp42vghx1kha1207gha-gnutls-3.6.2-devdoc
gzipping man pages under /nix/store/a86d5lpa4iv85cp42vghx1kha1207gha-gnutls-3.6.2-devdoc/share/man/
strip is /nix/store/90inw6g600vm645k207j4z0qv4ln1f1g-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/a86d5lpa4iv85cp42vghx1kha1207gha-gnutls-3.6.2-devdoc
checking for references to /build in /nix/store/a86d5lpa4iv85cp42vghx1kha1207gha-gnutls-3.6.2-devdoc...
/nix/store/hgwks3akpvzilm746sc59jsbprvw7cii-gnutls-3.6.2-bin
```
