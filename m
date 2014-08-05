From: "kowey" <kowey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swi-prolog 6.6.3 on Darwin crashes with Abort trap: 6
Date: Tue, 05 Aug 2014 09:03:25 +0000
Message-ID: <3468.c51169346@nixpkgs.nixlore.dev>
In-Reply-To: <3468@nixpkgs.nixlore.dev>
References: <3468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3468#issuecomment-51169346
X-GitHub-Login: kowey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following this [stackoverflow thread](http://stackoverflow.com/questions/19594148/swi-prolog-aborts-after-installation-via-homebrew) I also notice that calling it from its actual path (in my case, /nix/store/1xy4vrm1nrqjfx8zm0m07drbbakx09q3-swi-prolog-6.6.3/bin/swipl ) instead of the $HOME/.nix-profile/bin/swipl symlink works…
