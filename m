From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs as service -> replace emacs by emacsclient in relevant .desktop file
Date: Sat, 10 Feb 2018 11:07:15 +0000
Message-ID: <30396.c364643933@nixpkgs.nixlore.dev>
In-Reply-To: <30396@nixpkgs.nixlore.dev>
References: <30396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30396#issuecomment-364643933
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, It's clear what you suggest now.

I don't think it's a good idea to replace emacs in the desktop file, since even on a system running the daemon it can be useful to start full emacs.
For example: I use emacs for email and for IRC, and both use their own instance of emacs, cause otherwise it mixes up the buffers with my normal editing.

It might be useful to have an emacsclient desktop file. Would that be a solution for you?
