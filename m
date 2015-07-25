From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No documentation on valid symbol/variable names
Date: Sat, 25 Jul 2015 13:49:51 +0000
Message-ID: <8983.c124848631@nixpkgs.nixlore.dev>
In-Reply-To: <8983@nixpkgs.nixlore.dev>
References: <8983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8983#issuecomment-124848631
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The docs could be improved in this respect, I suppose, though I find adding a full grammar counter-productive (and it is in the source tree). This is more of a nix issue than nixpkgs, but I'll leave it open.

There are some examples in http://nixos.org/nix/manual/#ssec-values (in "sets" section); specifically, it's mentioned that you can use anything as attribute names as long as it's double-quoted. This could be split away into a section about identifier names, as I think the same rules should apply to let-bindings as well (i.e. if they don't, we should unify them).
