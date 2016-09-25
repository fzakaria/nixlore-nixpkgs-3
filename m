From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing generated Emacs packages
Date: Sun, 25 Sep 2016 22:54:04 +0000
Message-ID: <18934.c249451914@nixpkgs.nixlore.dev>
In-Reply-To: <18934@nixpkgs.nixlore.dev>
References: <18934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18934#issuecomment-249451914
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel I'm supportive of whatever you choose.

I wonder, in addition, about the various emacs packages either in `all-package.nix` or `emacs-package.nix`, the vast majority of which are equally superfluous, and often out-of-date.

It seems that if they are left in place, they're just going to represent an attractive nuisance---leading users to use them, and developers to add additional packages, or update existing ones, at which point we have the worst of both worlds?

I dunno, maybe I'm trying to be too hard-line about it, but it seems like most if not all deserve the same treatment.
