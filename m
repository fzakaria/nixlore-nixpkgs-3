From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs: msgpack changes and neovim update
Date: Sat, 10 Feb 2018 12:46:51 +0000
Message-ID: <34809.c364649403@nixpkgs.nixlore.dev>
In-Reply-To: <34809@nixpkgs.nixlore.dev>
References: <34809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34809#issuecomment-364649403
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, totally forgot about neovim expression too.

Just to be sure:
   You want me to clean my git history to have one commit per package?

Would the following structure be ok?

* move msgpack expression out of python-packages
* bump version of msgpack
* add msgpack-python
* bump version of neovim
