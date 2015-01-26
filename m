From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraries/libbladeRF: Fix documentation build
Date: Mon, 26 Jan 2015 08:56:46 +0000
Message-ID: <5962.c71430194@nixpkgs.nixlore.dev>
In-Reply-To: <5962@nixpkgs.nixlore.dev>
References: <5962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5962#issuecomment-71430194
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails while generating the manpage:

```
[100%] Generating bladeRF-cli.1
Constant subroutine main::LC_ALL redefined at /nix/store/482l1wbyrbqzy8pm0mh9psvk7f7x2qnf-perl-5.20.1/lib/perl5/5.20.1/Exporter.pm line 66.
 at /nix/store/glg7vc73js5pmhg23c452105ngcqw56y-help2man-1.46.4/bin/.help2man-wrapped line 29.
Prototype mismatch: sub main::LC_ALL () vs none at /nix/store/482l1wbyrbqzy8pm0mh9psvk7f7x2qnf-perl-5.20.1/lib/perl5/5.20.1/Exporter.pm line 66.
 at /nix/store/glg7vc73js5pmhg23c452105ngcqw56y-help2man-1.46.4/bin/.help2man-wrapped line 29.
help2man: can't get `--help' info from ./bladeRF-cli
Try `--no-discard-stderr' if option outputs to stderr
```
