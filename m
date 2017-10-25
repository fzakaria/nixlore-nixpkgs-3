From: "ciil" <ciil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: 2016 -> 2017
Date: Wed, 25 Oct 2017 18:58:52 +0000
Message-ID: <30332.c339435515@nixpkgs.nixlore.dev>
In-Reply-To: <30332@nixpkgs.nixlore.dev>
References: <30332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30332#issuecomment-339435515
X-GitHub-Login: ciil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I can verify the build of scheme-full on NixOS with nix 1.12. And as long as it builds, everything seems to be in working order so far (at least all of my personal .tex scripts compile [mostly xelatex and pdflatex, some lualatex], but I've not tested more than that; also, I won't come around to try any more than that for at least the next three weeks).

As for serving the tex packages: @fpletz, could you possibly mirror a snapshot on nixos.community?
