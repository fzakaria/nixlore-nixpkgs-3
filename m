From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krb5: add linux keyring support
Date: Mon, 20 Aug 2018 02:53:46 +0000
Message-ID: <45360.c414183553@nixpkgs.nixlore.dev>
In-Reply-To: <45360@nixpkgs.nixlore.dev>
References: <45360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45360#issuecomment-414183553
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45360&attempt_id=01faae20-97a1-4d3c-8ae0-e950238e0a47)

Attempted: krb5

Partial log (click to expand)
```
shrinking /nix/store/07dflyg3gms451bm94ybv7vp22q1fz3d-krb5-1.15.2-dev/bin/ktutil
shrinking /nix/store/07dflyg3gms451bm94ybv7vp22q1fz3d-krb5-1.15.2-dev/bin/kadmin
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/07dflyg3gms451bm94ybv7vp22q1fz3d-krb5-1.15.2-dev/lib  /nix/store/07dflyg3gms451bm94ybv7vp22q1fz3d-krb5-1.15.2-dev/bin
patching script interpreter paths in /nix/store/07dflyg3gms451bm94ybv7vp22q1fz3d-krb5-1.15.2-dev
/nix/store/07dflyg3gms451bm94ybv7vp22q1fz3d-krb5-1.15.2-dev/bin/krb5-config: interpreter directive changed from "/bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
/nix/store/07dflyg3gms451bm94ybv7vp22q1fz3d-krb5-1.15.2-dev/bin/k5srvutil: interpreter directive changed from "/bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
/nix/store/07dflyg3gms451bm94ybv7vp22q1fz3d-krb5-1.15.2-dev/bin/compile_et: interpreter directive changed from "/bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/07dflyg3gms451bm94ybv7vp22q1fz3d-krb5-1.15.2-dev...
/nix/store/fx2lwq6r7dcjq82kalj4g9qqm3j149l3-krb5-1.15.2
```
