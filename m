From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ircdHybrid: 8.2.21 -> 8.2.22
Date: Thu, 22 Mar 2018 20:44:26 +0000
Message-ID: <37652.c375451318@nixpkgs.nixlore.dev>
In-Reply-To: <37652@nixpkgs.nixlore.dev>
References: <37652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37652#issuecomment-375451318
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37652&attempt_id=65b78341-7a56-446f-b84c-aac593dc8cdb)

Attempted: ircdHybrid

Partial log (click to expand)
```
shrinking /nix/store/n2r0nyc2csp35gyb3z3vb343hpgxlr30-ircd-hybrid-8.2.22/lib/ircd-hybrid/modules/m_die.so
shrinking /nix/store/n2r0nyc2csp35gyb3z3vb343hpgxlr30-ircd-hybrid-8.2.22/lib/ircd-hybrid/modules/m_bmask.so
shrinking /nix/store/n2r0nyc2csp35gyb3z3vb343hpgxlr30-ircd-hybrid-8.2.22/bin/ircd
shrinking /nix/store/n2r0nyc2csp35gyb3z3vb343hpgxlr30-ircd-hybrid-8.2.22/bin/mkpasswd
gzipping man pages under /nix/store/n2r0nyc2csp35gyb3z3vb343hpgxlr30-ircd-hybrid-8.2.22/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/n2r0nyc2csp35gyb3z3vb343hpgxlr30-ircd-hybrid-8.2.22/lib  /nix/store/n2r0nyc2csp35gyb3z3vb343hpgxlr30-ircd-hybrid-8.2.22/bin
patching script interpreter paths in /nix/store/n2r0nyc2csp35gyb3z3vb343hpgxlr30-ircd-hybrid-8.2.22
checking for references to /build in /nix/store/n2r0nyc2csp35gyb3z3vb343hpgxlr30-ircd-hybrid-8.2.22...
/nix/store/n2r0nyc2csp35gyb3z3vb343hpgxlr30-ircd-hybrid-8.2.22
```
