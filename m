From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs-packages: elpy init at 1.9.0 + deps (yasnippet, etc...)
Date: Fri, 25 Sep 2015 12:20:50 +0000
Message-ID: <10043.c143201755@nixpkgs.nixlore.dev>
In-Reply-To: <10043@nixpkgs.nixlore.dev>
References: <10043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10043#issuecomment-143201755
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nope, I renamed `highlight-indentation` and changed it to be built with `melpa` builder. And dropped the copy-paste. 

Yes.

> As far as I could see I did not change any `src`s.

I did not say you changed anything in that regard.
I just explicited my assumption that my tryouts failed because of the use of `melpaBuild` and `fetchFromGithub` (which is not apparent on the commits because i squashed it), nothing else.

> I confirm it works (still from build stand point).

It worked locally but not from a fresh start. Which fortunately, travis-ci caught.
The highlight-indentation github url was not right. The highlight-indentation repository is https://github.com/antonj/Highlight-Indentation-for-Emacs...

Anyway, fixed it, rebased and forced push the code.

I still need to ensure the runtime is ok (which it is from the emacs' package standpoint but i don't know yet for the package's use per say).

Again, thanks oxij, great help!

Cheers,
