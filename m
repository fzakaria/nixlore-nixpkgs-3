From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] janeStreet: 0.9.0 -> 0.10.0 [WIP]
Date: Tue, 06 Mar 2018 19:40:09 +0000
Message-ID: <35439.c370902595@nixpkgs.nixlore.dev>
In-Reply-To: <35439@nixpkgs.nixlore.dev>
References: <35439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35439#issuecomment-370902595
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35439&attempt_id=56738f09-2545-44ba-9ca1-76817323c030)

Partial log (click to expand)
```
         | `Word of Core.String.t ] Patience_diff_lib__Patience_diff.Hunk.t
         list
       but an expression was expected of type
         'a Patdiff_lib.Import.Patience_diff.Hunks.t =
           'a Patience_diff_lib__Patience_diff.Hunk.t list

Waiting for 1 job to finish.
make: *** [Makefile:5: default] Error 1
builder for ‘/nix/store/df30fid1ygkpfd0cb3ly4fvqa39614mn-ocaml4.04.2-patdiff-0.10.0.drv’ failed with exit code 2
error: build of ‘/nix/store/df30fid1ygkpfd0cb3ly4fvqa39614mn-ocaml4.04.2-patdiff-0.10.0.drv’ failed
```
