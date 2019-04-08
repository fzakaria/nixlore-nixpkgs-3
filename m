From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LaTeX cards in Anki render blank
Date: Mon, 08 Apr 2019 00:32:10 +0000
Message-ID: <59091.c480647320@nixpkgs.nixlore.dev>
In-Reply-To: <59091@nixpkgs.nixlore.dev>
References: <59091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59091#issuecomment-480647320
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm testing on a clean NixOS system against the currnet master branch of nixpkgs. I have no problem running
```
nix-shell -p texlive.combined.scheme-full --pure --run "dvipng test.dvi"
```
Anki renders latex for me too.

You could try removing ~/.texlive2018
