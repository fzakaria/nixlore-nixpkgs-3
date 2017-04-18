From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Automated Emacs package updates
Date: Tue, 18 Apr 2017 11:46:28 +0000
Message-ID: <24979.c294801969@nixpkgs.nixlore.dev>
In-Reply-To: <24979@nixpkgs.nixlore.dev>
References: <24979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24979#issuecomment-294801969
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, the Travis failure is an unrelated issue with the manual:

```
Writing /nix/store/n7nqqixhpq1d7vyn6dhid43hlhva37fa-manual-olinkdb/manual.db for book(book-nixos-manual)

./man-pages.xml:628: element para: Relax-NG validity error : Did not expect element para there

./man-pages.xml:3: element variablelist: Relax-NG validity error : Element refsection has extra content: variablelist

./man-pages.xml:29: element refsection: Relax-NG validity error : Element refentry has extra content: refsection

./man-pages.xml:3: element reference: Relax-NG validity error : Element reference failed to validate content

./man-pages.xml fails to validate

builder for ‘/nix/store/yz3pdci127qwy2g4cjbw5vlpc37bns2g-manual-olinkdb.drv’ failed with exit code 3

cannot build derivation ‘/nix/store/m782k2h35wvzrdqagvcc81zf59svpq25-nixos-manual.drv’: 1 dependencies couldn't be built

killing process 7003

error: build of ‘/nix/store/m782k2h35wvzrdqagvcc81zf59svpq25-nixos-manual.drv’ failed
```
