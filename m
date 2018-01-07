From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add subdirectories of site-lisp/ to Emacs' load-path
Date: Sun, 07 Jan 2018 13:59:40 +0000
Message-ID: <33412.c355824687@nixpkgs.nixlore.dev>
In-Reply-To: <33412@nixpkgs.nixlore.dev>
References: <33412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33412#issuecomment-355824687
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another issue about mu4e requiring to fix emacs
Why can't somebody just fix mu4e instead of making emacs startup slower?
Like make a wrapper for it like `emacs-packages.nix` has for Agda or
just put `.el` files into a correct place like `notmuch` package does?

I see #31722 wanted to do this, but then changed its mind :(
