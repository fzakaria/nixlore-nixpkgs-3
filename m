From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser ":help" does not work
Date: Sat, 28 Nov 2015 19:09:34 +0000
Message-ID: <8568.c160329810@nixpkgs.nixlore.dev>
In-Reply-To: <8568@nixpkgs.nixlore.dev>
References: <8568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8568#issuecomment-160329810
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I asked @The-Compiler about this on irc, and it turns out the tarbal has the docs in them, whereas in the regular git release commit you have to generate them yourself.
[Here](https://github.com/magnetophon/nixpkgs/blob/8c44b45-borknix/pkgs/applications/networking/browsers/qutebrowser/default.nix) is the solution; a different src.

I'll do a PR when I also get gstreamer working.
