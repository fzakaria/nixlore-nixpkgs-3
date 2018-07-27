From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update skarnet packages & add ssl support to s6-networking
Date: Fri, 27 Jul 2018 07:30:55 +0000
Message-ID: <44145.c408336755@nixpkgs.nixlore.dev>
In-Reply-To: <44145@nixpkgs.nixlore.dev>
References: <44145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44145#issuecomment-408336755
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44145&attempt_id=4f827fae-9b29-42ec-81ce-81ce9d1449f5)

Attempted: execline, s6, s6-dns, s6-networking, skalibs

The following builds were skipped because they don't evaluate on x86_64-darwin: s6-rc

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/p21ld3nl3jgn0wai9hwxw1rzdxqfgi3b-s6-networking-2.3.0.2-dev
strip is /nix/store/sixx1lfy97125f6hxymbwn64cb8z62p3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/s1v1gk4ssrxz4mn4qxbmbg0826pljcmx-s6-networking-2.3.0.2-doc
strip is /nix/store/sixx1lfy97125f6hxymbwn64cb8z62p3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/j0wyhg11rk16q0y2pv1kias2r15g0wr9-s6-networking-2.3.0.2
/nix/store/r1l73k8w7nfcqjxbrxmw5g68bknsx2f8-execline-2.5.0.0-bin
/nix/store/q2m7r8cl59mphh178z9jfyxz4q05vfls-s6-2.7.1.1
/nix/store/gqbx7hq4cm40kjldy004ngws4gnq2mcp-s6-dns-2.3.0.0-bin
/nix/store/9kk43b9af5my9x42hrrky1akzall79xq-s6-networking-2.3.0.2-bin
/nix/store/9zwyw725zi3af88lvfd9kwc1l2ghx9v2-skalibs-2.6.4.0-lib
```
