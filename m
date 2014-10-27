From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make cabal install fail
Date: Mon, 27 Oct 2014 20:51:20 +0000
Message-ID: <4666.c60666979@nixpkgs.nixlore.dev>
In-Reply-To: <4666@nixpkgs.nixlore.dev>
References: <4666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4666#issuecomment-60666979
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, if someone makes this modification, then please make sure there remains a way to install the pristine unpatched `cabal` utility, because I don't want to be bothered with `--yes-I-really-want-this` flags. IMHO, cabal and Nix interact quite nicely (particular when using sandboxes), and I've never felt a need to be warned about running `cabal install` or anything like that. If others want that behavior, then that's fine, but please don't force it on everyone.
