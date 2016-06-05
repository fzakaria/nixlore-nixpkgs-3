From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs-24.5 macport build fails on OS X
Date: Sun, 05 Jun 2016 23:55:37 +0000
Message-ID: <12863.c223845754@nixpkgs.nixlore.dev>
In-Reply-To: <12863@nixpkgs.nixlore.dev>
References: <12863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12863#issuecomment-223845754
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know, because the pull request I made to fix it hasn't been accepted. 

I don't know why it hasn't been accepted. The fix shouldn't be controversial as it's a very common issue when linking on OS X, and this wouldn't be the first package in Nix to use this work-around on that platform.

The discussion for the pull request went off on a tangent that had nothing to do with the fix, nor the problem that it was submitted for.

I got tired of waiting and just created my own branch which incorporates this change, and that's what I work from, so I don't know if the problem still exists in upstream Nix.
