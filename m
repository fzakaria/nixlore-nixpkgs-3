From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdp: 1.0.10 -> 1.0.12
Date: Sat, 27 Jan 2018 09:43:51 +0000
Message-ID: <34319.r92021852@nixpkgs.nixlore.dev>
In-Reply-To: <34319@nixpkgs.nixlore.dev>
References: <34319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34319#pullrequestreview-92021852
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-darwin

```
install -d /nix/store/i5m8allgf6j8x2h1i54mkx4b1kp1hcqc-mdp-1.0.12/bin
install -m 755 mdp /nix/store/i5m8allgf6j8x2h1i54mkx4b1kp1hcqc-mdp-1.0.12/bin/mdp
install -d /nix/store/i5m8allgf6j8x2h1i54mkx4b1kp1hcqc-mdp-1.0.12/share/man/man1
install -m 644 mdp.1 /nix/store/i5m8allgf6j8x2h1i54mkx4b1kp1hcqc-mdp-1.0.12/share/man/man1/mdp.1
post-installation fixup
gzipping man pages under /nix/store/i5m8allgf6j8x2h1i54mkx4b1kp1hcqc-mdp-1.0.12/share/man/
strip is /nix/store/i1zz228nl3bljcbb83fq0rq7lr7nvv4y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/i5m8allgf6j8x2h1i54mkx4b1kp1hcqc-mdp-1.0.12/bin
patching script interpreter paths in /nix/store/i5m8allgf6j8x2h1i54mkx4b1kp1hcqc-mdp-1.0.12
/nix/store/i5m8allgf6j8x2h1i54mkx4b1kp1hcqc-mdp-1.0.12
```
