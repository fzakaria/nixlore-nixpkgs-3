From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: po-mode for Emacs is not installed with gettext
Date: Wed, 11 Jul 2018 07:21:08 +0000
Message-ID: <17466.c404070421@nixpkgs.nixlore.dev>
In-Reply-To: <17466@nixpkgs.nixlore.dev>
References: <17466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17466#issuecomment-404070421
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@michalrus Ah, then it shouldn’t be hard to put that into nixpkgs, right? Maybe change the kind of hacky `find` to a series of explicit `mv` operations, but other that that it looks sensible. You could also think about putting it into its own output, like `emacs` or `elisp` (I don’t know what’s the convention here, maybe grep your store for it).
