From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build python36Packages.pycairo
Date: Fri, 31 Mar 2017 12:59:21 +0000
Message-ID: <24501.c290705140@nixpkgs.nixlore.dev>
In-Reply-To: <24501@nixpkgs.nixlore.dev>
References: <24501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24501#issuecomment-290705140
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like [this line](https://github.com/NixOS/nixpkgs/blob/00689b20a8a1c9c6c24891c46669b0e6b0f7d68c/pkgs/development/python-modules/pycairo/default.nix#L36) needs to be updated to work with `isPy36` as well.
