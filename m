From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make cabal install fail
Date: Sun, 26 Oct 2014 13:05:39 +0000
Message-ID: <4666.c60516775@nixpkgs.nixlore.dev>
In-Reply-To: <4666@nixpkgs.nixlore.dev>
References: <4666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4666#issuecomment-60516775
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anything in regular phases is useless if you're building more than one thing at once because it will almost certainly scroll off and the user will never see it. If we had a way to inform user of extra messages from package builds which would be printed in the end of the whole build process then it might have been more viable. `portage` on Gentoo does this, it is a good way to inform a user of something on per-package basis without them having to search for the information or look into nix expression.

I thought I had an issue or an e-mail about this ‘print message after build’ thing but somehow I can't locate it now.
