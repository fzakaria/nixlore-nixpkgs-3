From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix release notes XML para closing tag
Date: Tue, 20 Nov 2018 18:52:55 +0000
Message-ID: <50852.r176922414@nixpkgs.nixlore.dev>
In-Reply-To: <50852@nixpkgs.nixlore.dev>
References: <50852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50852#pullrequestreview-176922414
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
~/tmp/nixpkgs/nixpkgs-PR50852 $ time nix-build nixos/release.nix -A manual.x86_64-linux
these derivations will be built:
  /nix/store/2rq7w1zwnf8qly4zclnhw5ncxvdsp657-nixos-manual-combined.drv
  /nix/store/i714p2dz2fv3anwap8lvzl88hzbr743z-manual-olinkdb.drv
  /nix/store/bp4wm1ny2c4fy1g7ch4f7x8zbq5w5y9p-nixos-manual-html.drv
building '/nix/store/2rq7w1zwnf8qly4zclnhw5ncxvdsp657-nixos-manual-combined.drv'...

manual-combined.xml validates

man-pages-combined.xml validates
building '/nix/store/i714p2dz2fv3anwap8lvzl88hzbr743z-manual-olinkdb.drv'...
Writing /nix/store/3s877a69vyyyycmbla2i9r0qw57rblak-manual-olinkdb/manual.db for book(book-nixos-manual)
building '/nix/store/bp4wm1ny2c4fy1g7ch4f7x8zbq5w5y9p-nixos-manual-html.drv'...
Writing options.html for appendix(ch-options)
Writing release-notes.html for appendix(ch-release-notes)
Writing index.html for book(book-nixos-manual)
/nix/store/0v21hn83zl190wvv6x3nbhx4c1qwjrkz-nixos-manual-html

 → exit status: 0
 → user: 1.78, system: 0.16, elapsed: 0:24.00
 → cpu: 8%, max mem: 513724, avg mem: 0, unshared: 0
 → I/O: <I:0 O:0>, sock: <r:0 s:0>
```

Reviewed-by: samueldr <samueldr@users.noreply.github.com>
