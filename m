From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.23.12 -> 0.23.13
Date: Fri, 17 Aug 2018 03:26:26 +0000
Message-ID: <45174.c413747197@nixpkgs.nixlore.dev>
In-Reply-To: <45174@nixpkgs.nixlore.dev>
References: <45174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45174#issuecomment-413747197
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45174&attempt_id=1a2e6dc9-757e-46c9-8473-305e51b40650)

Attempted: p11-kit

Partial log (click to expand)
```
post-installation fixup
Patching '/nix/store/9fcpv6khgqdvdgf75rd8qzqiakn01w71-p11-kit-0.23.13-dev/lib/pkgconfig/p11-kit-1.pc' includedir to output /nix/store/9fcpv6khgqdvdgf75rd8qzqiakn01w71-p11-kit-0.23.13-dev
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/h7jnlppy26zlbirgc1ibfzhnnzqh9ayd-p11-kit-0.23.13/lib  /nix/store/h7jnlppy26zlbirgc1ibfzhnnzqh9ayd-p11-kit-0.23.13/libexec
patching script interpreter paths in /nix/store/h7jnlppy26zlbirgc1ibfzhnnzqh9ayd-p11-kit-0.23.13
/nix/store/h7jnlppy26zlbirgc1ibfzhnnzqh9ayd-p11-kit-0.23.13/libexec/p11-kit/trust-extract-compat: interpreter directive changed from "/bin/sh" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/sh"
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9fcpv6khgqdvdgf75rd8qzqiakn01w71-p11-kit-0.23.13-dev/lib  /nix/store/9fcpv6khgqdvdgf75rd8qzqiakn01w71-p11-kit-0.23.13-dev/bin
patching script interpreter paths in /nix/store/9fcpv6khgqdvdgf75rd8qzqiakn01w71-p11-kit-0.23.13-dev
/nix/store/h7jnlppy26zlbirgc1ibfzhnnzqh9ayd-p11-kit-0.23.13
```
