From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing man pages for packages with multiple outputs
Date: Fri, 07 Apr 2017 20:01:54 +0000
Message-ID: <24717.c292637752@nixpkgs.nixlore.dev>
In-Reply-To: <24717@nixpkgs.nixlore.dev>
References: <24717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24717#issuecomment-292637752
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's intentional, as it's a little difficult to guess what parts a user wants.  Configurability for `nix-env` is missing ATM, though it wouldn't be difficult to add an option to `~/.nixpkgs/config.nix`.

You can `nix-env -iA nixpkgs.nix.man`, but that's not much convenient.
