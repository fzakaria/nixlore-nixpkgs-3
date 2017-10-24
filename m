From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.dpdgraph: remove support for coq 8.7
Date: Tue, 24 Oct 2017 11:46:03 +0000
Message-ID: <30698.c338963458@nixpkgs.nixlore.dev>
In-Reply-To: <30698@nixpkgs.nixlore.dev>
References: <30698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30698#issuecomment-338963458
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl Thanks for the comments.

@maximedenes 
> We could also think about generating the packages from the Coq Package Index, rather than having an ad-hoc collection, btw: https://coq.inria.fr/packages

Indeed, and this is something that is done for some other languages (e.g. Haskell from Stack I think, or Emacs from MELPA) and we can even adapt the way the meta data is stored if it helps.

Shouldn't we open a [new issue](https://github.com/NixOS/nixpkgs/issues/new) to track this?
