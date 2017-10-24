From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should "emacsWrapper" also wrap PATH and PYTHONPATH?
Date: Tue, 24 Oct 2017 14:04:10 +0000
Message-ID: <30705.c339001241@nixpkgs.nixlore.dev>
In-Reply-To: <30705@nixpkgs.nixlore.dev>
References: <30705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30705#issuecomment-339001241
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Direnv + emac-direnv sounds like a very nice combination but it doesn't solve the core issue of making non-elisp tooling available.

Actually it does. It means you can have all your python stuff available in one project and haskell in another without them ever stepping on each other and the dependencies defined per project, so whoever else is working on that same project will have everything available as well. 

> I personally want to use the same tooling regardless of project setup.

For some things, sure. So you wrap what you need - I don't think we can decide on what everybody needs which is the problem.
