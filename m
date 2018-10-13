From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: add SSL_CERT_FILE
Date: Sat, 13 Oct 2018 12:59:56 +0000
Message-ID: <48317.c429539996@nixpkgs.nixlore.dev>
In-Reply-To: <48317@nixpkgs.nixlore.dev>
References: <48317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48317#issuecomment-429539996
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48317&attempt_id=f5481419-5c9e-48b0-ad4f-50af6003c2bb)

Attempted: gnutls

Partial log (click to expand)
```
gzipping man pages under /nix/store/3q3zkvmh4i5pdx3rnqcpfmwnk8wqbpv5-gnutls-3.6.2-man/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/3q3zkvmh4i5pdx3rnqcpfmwnk8wqbpv5-gnutls-3.6.2-man
checking for references to /build in /nix/store/3q3zkvmh4i5pdx3rnqcpfmwnk8wqbpv5-gnutls-3.6.2-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/hk3znpffhpqxh5w9ml7qvcfmrbm72s2k-gnutls-3.6.2-devdoc
gzipping man pages under /nix/store/hk3znpffhpqxh5w9ml7qvcfmrbm72s2k-gnutls-3.6.2-devdoc/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/hk3znpffhpqxh5w9ml7qvcfmrbm72s2k-gnutls-3.6.2-devdoc
checking for references to /build in /nix/store/hk3znpffhpqxh5w9ml7qvcfmrbm72s2k-gnutls-3.6.2-devdoc...
/nix/store/wlrkinjqqjzyi130y0474xy64ph4flva-gnutls-3.6.2-bin
```
