From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Tue, 25 Aug 2015 09:24:18 +0000
Message-ID: <287.c134537854@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-134537854
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, here are the Nix expressions I made for a few texlive components: http://pastebin.com/AdZPXTFQ

The main reason for separating out programs like xdvi was to prevent the rest of TeX from depending on X11, ghostscript etc.
