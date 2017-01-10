From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate AsciiDoc to TeXLive, mark Tetex as broken
Date: Tue, 10 Jan 2017 07:15:42 +0000
Message-ID: <21770.c271503358@nixpkgs.nixlore.dev>
In-Reply-To: <21770@nixpkgs.nixlore.dev>
References: <21770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21770#issuecomment-271503358
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To `texlive.*`.  There are some examples in nixpkgs, e.g. `git grep 'inherit (texlive)'`, or  `texlive.combined.scheme-small` might be enough in some cases. [texlive docs](http://nixos.org/nixpkgs/manual/#sec-language-texlive)
