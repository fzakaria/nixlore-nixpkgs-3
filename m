From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libsForQt5.qgpgme fails tests (breaking kde/plasma)
Date: Tue, 08 Jan 2019 19:06:51 +0000
Message-ID: <53632.c452415225@nixpkgs.nixlore.dev>
In-Reply-To: <53632@nixpkgs.nixlore.dev>
References: <53632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53632#issuecomment-452415225
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, strange, I'm getting the same failure on master (using `nix-build --check`), forcing single core does not fix the problem though, so probably not a race condition.

I've reported the failure as you suggested: https://dev.gnupg.org/T3815#121448
