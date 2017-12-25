From: "berce" <berce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Orca: init 3.26.0
Date: Mon, 25 Dec 2017 09:34:33 +0000
Message-ID: <32866.c353854224@nixpkgs.nixlore.dev>
In-Reply-To: <32866@nixpkgs.nixlore.dev>
References: <32866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32866#issuecomment-353854224
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great work!
Did you succeed testing it without a braille device? There's some instructions to do it on the [Orca wiki](https://wiki.gnome.org/Projects/Orca/Braille), but I couldn't pass arguments to `brltty`yet.
~~In the section [Troubleshooting](https://wiki.gnome.org/Projects/Orca/Braille/#Troubleshooting) at the same page, there's also mentioned that python bindings are often missing. I see no reference to python in our `brltty` package. An [old source](http://brltty.com/pipermail/brltty/2012-February/008397.html) mentions pyrex to be a runtime dependency of `brltty` pythonbindings.~~

Merry Christmas!
