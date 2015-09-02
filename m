From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Wed, 02 Sep 2015 16:25:13 +0000
Message-ID: <287.c137154722@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-137154722
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any TeX-extending packages outside `texlive` likely won't work together with it without changes. Thanks for the feedback! I'm still thinking of doing the `pkgFilter` thing in a different way from user point of view, but maybe I'll just leave it &ndash; I do want to have this in 15.09 in some form.
