From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.camlp5: 7.05 -> 7.06
Date: Thu, 23 Aug 2018 21:04:02 +0000
Message-ID: <45326.c415570465@nixpkgs.nixlore.dev>
In-Reply-To: <45326@nixpkgs.nixlore.dev>
References: <45326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45326#issuecomment-415570465
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45326&attempt_id=090730ac-eb9c-45b5-8e10-13a682e351b6)

Attempted: ocamlPackages.camlp5_strict, ocamlPackages.camlp5_transitional

Partial log (click to expand)
```
fi
make[1]: Leaving directory '/private/tmp/nix-build-camlp5_transitional-7.06.drv-0/source/compile'
post-installation fixup
moving /nix/store/8nrbpqmmvf1y8rpc4zdn9v2xivdi93hp-camlp5_transitional-7.06/man to /nix/store/8nrbpqmmvf1y8rpc4zdn9v2xivdi93hp-camlp5_transitional-7.06/share/man
gzipping man pages under /nix/store/8nrbpqmmvf1y8rpc4zdn9v2xivdi93hp-camlp5_transitional-7.06/share/man/
patching script interpreter paths in /nix/store/8nrbpqmmvf1y8rpc4zdn9v2xivdi93hp-camlp5_transitional-7.06
/nix/store/8nrbpqmmvf1y8rpc4zdn9v2xivdi93hp-camlp5_transitional-7.06/bin/mkcamlp5.opt: interpreter directive changed from "/bin/sh" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/sh"
/nix/store/8nrbpqmmvf1y8rpc4zdn9v2xivdi93hp-camlp5_transitional-7.06/bin/mkcamlp5: interpreter directive changed from "/bin/sh" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/sh"
/nix/store/mi56b6pb9r5dkwvyfnb8fmhg49dv8l79-camlp5-7.06
/nix/store/8nrbpqmmvf1y8rpc4zdn9v2xivdi93hp-camlp5_transitional-7.06
```
