From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to install virtualenvwrapper for Python 3.5
Date: Sun, 05 Jun 2016 09:23:30 +0000
Message-ID: <15973.c223801958@nixpkgs.nixlore.dev>
In-Reply-To: <15973@nixpkgs.nixlore.dev>
References: <15973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15973#issuecomment-223801958
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing out `nix-shell`. I read about it but I couldn't quite figure out how I can use it to replace `virtualenv`. For instance, is it possible to install packages via `pip` into that development environment without `virtualenv`.

I found this, but seems quite experimental and not very well working yet:
https://github.com/garbas/nix-virtualenv

Also, I found these interesting posts:
http://datakurre.pandala.org/2015/10/nix-for-python-developers.html
http://datakurre.pandala.org/2014/09/nix-expressions-as-executable-commands.html
http://hydra.nixos.org/build/36620138/download/1/nixpkgs/manual.html#python

So, perhaps I'll study a bit and see what would be a good approach. Anyway, I like the `virtualenv` integrations, for instance, in Emacs (e.g., possibility to activate different virtualenvs within Emacs and run unit tests etc) and `workon myproject` in `virtualenvwrapper`

Thanks!
