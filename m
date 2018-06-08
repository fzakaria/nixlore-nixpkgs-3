From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmlsec: 1.2.25 -> 1.2.26
Date: Fri, 08 Jun 2018 05:06:46 +0000
Message-ID: <41655.c395648340@nixpkgs.nixlore.dev>
In-Reply-To: <41655@nixpkgs.nixlore.dev>
References: <41655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41655#issuecomment-395648340
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41655&attempt_id=c8e9a7f2-cf7b-478e-84c2-7662df7794a1)

Attempted: xmlsec

Partial log (click to expand)
```
Patching '/nix/store/93xrgiy622xk24jsvxka9n42ay1mrv96-xmlsec-1.2.26-dev/lib/pkgconfig/xmlsec1.pc' includedir to output /nix/store/93xrgiy622xk24jsvxka9n42ay1mrv96-xmlsec-1.2.26-dev
gzipping man pages under /nix/store/8bffn4axrs79b4sbghknj3cq0khh05gh-xmlsec-1.2.26/share/man/
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8bffn4axrs79b4sbghknj3cq0khh05gh-xmlsec-1.2.26/lib  /nix/store/8bffn4axrs79b4sbghknj3cq0khh05gh-xmlsec-1.2.26/bin
patching script interpreter paths in /nix/store/8bffn4axrs79b4sbghknj3cq0khh05gh-xmlsec-1.2.26
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/93xrgiy622xk24jsvxka9n42ay1mrv96-xmlsec-1.2.26-dev/lib  /nix/store/93xrgiy622xk24jsvxka9n42ay1mrv96-xmlsec-1.2.26-dev/bin
patching script interpreter paths in /nix/store/93xrgiy622xk24jsvxka9n42ay1mrv96-xmlsec-1.2.26-dev
/nix/store/93xrgiy622xk24jsvxka9n42ay1mrv96-xmlsec-1.2.26-dev/bin/xmlsec1-config: interpreter directive changed from " /bin/sh" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/sh"
/nix/store/8bffn4axrs79b4sbghknj3cq0khh05gh-xmlsec-1.2.26
```
