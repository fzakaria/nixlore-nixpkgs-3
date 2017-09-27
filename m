From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add some documentation on finding/getting an editor after installation
Date: Wed, 27 Sep 2017 18:58:16 +0000
Message-ID: <25376.c332622030@nixpkgs.nixlore.dev>
In-Reply-To: <25376@nixpkgs.nixlore.dev>
References: <25376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25376#issuecomment-332622030
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm all for setting EDITOR to something sane like `nano` by default and
for generalizing it similarly to X11.

> add one of the simple editors as well - gedit, mousepad or one of the other graphical easy ones. It is important to have a very low entry threshold to capture new potential users. Something like the 2 second rules on web pages: if the new OS does not work out of the box for the newbie, it is dumped...

I don't think this argument really applies to NixOS. Any OS that
_requires_ you to edit some configuration files before you even install
it is not for a newbie unless that newbie has some interested IT
personnel around.

I imagine it could be possible to make a usable GUI for
`configuration.nix` with text lenses (in Haskell), though.

But, in general, good installers (like Debian's) take a lot of effort to
produce and yet most people never ever install their OS and most people
that do install their OS could have just learned the shell commands.
