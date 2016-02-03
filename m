From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isabelle: 2014 -> 2015
Date: Wed, 03 Feb 2016 12:09:49 +0000
Message-ID: <8510.c179190385@nixpkgs.nixlore.dev>
In-Reply-To: <8510@nixpkgs.nixlore.dev>
References: <8510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8510#issuecomment-179190385
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we merge at least the update, without the texlive changes?

In any case, I'm not sure that we should include a specific texlive package set.  AFAICT `isabelle document` accepts a user-specified `root.tex` file as input, which could use any latex package, so you probably want to provide your own version of texlive anyhow.
