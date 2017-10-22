From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.{ssreflect,mathcomp}: 1.6.1 -> 1.6.2
Date: Sun, 22 Oct 2017 20:41:00 +0000
Message-ID: <30690.c338507454@nixpkgs.nixlore.dev>
In-Reply-To: <30690@nixpkgs.nixlore.dev>
References: <30690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30690#issuecomment-338507454
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `mathcomp` for Coq 8.4:
```
nix-build-coq8.4-mathcomp-1.6.2.drv-0/math-comp-mathcomp-1.6.2/mathcomp/ssreflect/eqtype.v", line 3, characters 0-44:
Error: Cannot find library mathcomp.ssreflect.ssreflect in loadpath
make[1]: *** [Makefile.coq:404: ssreflect/eqtype.vo] Error 1
```
