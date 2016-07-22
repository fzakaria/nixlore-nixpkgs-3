From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rakudo: 2016.04 -> 2016.07
Date: Fri, 22 Jul 2016 18:31:42 +0000
Message-ID: <17179.c234621078@nixpkgs.nixlore.dev>
In-Reply-To: <17179@nixpkgs.nixlore.dev>
References: <17179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17179#issuecomment-234621078
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/projects/nixpkgs]$ /nix/store/436vysgxxkajaszxd49g34px57z8yq73-rakudo-star-2016.07/bin/perl6
You may want to `panda install Readline` or `panda install Linenoise` or use rlwrap for a line editor

To exit type 'exit' or '^D'
> print "hi\n"
hi
> 
```
Other than this note about readline / linenoise, looks good from here.

---

Reviewed 1 of 1 files at r2.
Review status: all files reviewed at latest revision, all discussions resolved.

---

_Comments from [Reviewable](https://reviewable.io:443/reviews/nixos/nixpkgs/17179#-:-KNIrl8_gQfkGpLM2SOj:1351292014)_
