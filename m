From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elisp-ffi: init at git 2014-11-03
Date: Fri, 13 Nov 2015 10:41:03 +0000
Message-ID: <10984.c156393962@nixpkgs.nixlore.dev>
In-Reply-To: <10984@nixpkgs.nixlore.dev>
References: <10984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10984#issuecomment-156393962
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay then, looks like it changed since I last read it.

I'm absolutely fine with the current version if that derivation actually
works (I have not tested it, but I hope it will find that `ffi-glue`
binary in elpa directory, I'm too lazy to check).

Now, if that's the case, why would you need the other
`pkgs/applications/editors/emacs-modes/elisp-ffi/default.nix` and its
top-level attribute?
