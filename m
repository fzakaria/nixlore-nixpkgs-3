From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs as a service: set EDITOR in tty and set VISUAL
Date: Sun, 04 Feb 2018 08:51:52 +0000
Message-ID: <34467.c362891127@nixpkgs.nixlore.dev>
In-Reply-To: <34467@nixpkgs.nixlore.dev>
References: <34467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34467#issuecomment-362891127
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvl

1: I just renamed my .zshrc and logged in to a tty; problem remains.

2: I mostly use magit, but when I occasionally use git on the cli and commit, it drops me in nano.
Setting VISUAL fixes this.

The sources you cite mostly say to set VISUAL, and optionally set EDITOR to the same thing.
They also say that officially ``The EDITOR editor should be able to work without use of "advanced" terminal functionality (like old ed or ex mode of vi).``.
I won't go as far as advocating we actually do this...
