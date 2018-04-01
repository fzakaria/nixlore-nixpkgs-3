From: "rebeka-catalina" <rebeka-catalina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Undefined variable 'placeholder' after pipewire cleanup
Date: Sun, 01 Apr 2018 12:56:19 +0000
Message-ID: <38285.c377785042@nixpkgs.nixlore.dev>
In-Reply-To: <38285@nixpkgs.nixlore.dev>
References: <38285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38285#issuecomment-377785042
X-GitHub-Login: rebeka-catalina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know exactly how `nix-env -u` behaves but it's possible you have to update both channels to avoid the error.

I tried it, but now I have again two symlinks :
~/.nix-defexpr/channels@
and
~/.nix-defexpr/channels_root@

and I get a warning:

``
warning: name collision in input Nix expressions, skipping
‘/home/rebeka/.nix-defexpr/channels_root/nixpkgs’
``

That's why I deleted the channels symlink that day. I tried also to
remove the channel for my user, but this doesn't work.
I think I don't need two channels.

But nix-channel --update as user also didn't help.

> Note the ee28e35ba37 (root channel) in the path of the error.

What do mean with this?
