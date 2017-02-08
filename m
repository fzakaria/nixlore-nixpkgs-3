From: "samvher" <samvher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell sets $PYTHONPATH, normal environment does not
Date: Wed, 08 Feb 2017 14:08:17 +0000
Message-ID: <22548.c278337885@nixpkgs.nixlore.dev>
In-Reply-To: <22548@nixpkgs.nixlore.dev>
References: <22548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22548#issuecomment-278337885
X-GitHub-Login: samvher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my NixOS environment I'm not really using python so I intended to just have a single, global one. I expected that `vim_configurable` would in fact make sure that python is available, because it has python support. But maybe something goes wrong there - perhaps `vim_configurable` requires only python and does not call its packages, somehow.

Your second paragraph seems counter to my experiences :) It's what I expected as well though, that's why I put the issue here.

I guess if I will want to use `CoVim` (I actually never tried it before) I will just have to package it. I haven't done that before, but I will try to make some time for that.
