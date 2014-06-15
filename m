From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-scipy doesn't register properly in python's searchpatch
Date: Sun, 15 Jun 2014 21:34:31 +0000
Message-ID: <528.c46128664@nixpkgs.nixlore.dev>
In-Reply-To: <528@nixpkgs.nixlore.dev>
References: <528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528#issuecomment-46128664
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hitting this but I'm having a hard time understanding why numpy works and scipy doesn't. [1] is in my PYTHONPATH when I run through python-wrapper or in nix-shell. But scipy doesn't show up on PYTHONPATH. Both have `__init__.py` files etc. So I'm thinking this is related to how propagateInputs works but haven't I haven't made any progress so far. Am I missing anything obvious? 

[1]
`/nix/store/rwbyxjpr32jgzpl8b354kz1rj49dyvrx-python2.7-numpy-1.7.1/lib/python2.7/site-packages`
