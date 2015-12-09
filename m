From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: Move packages from all-packages.nix to python-packages.nix
Date: Wed, 09 Dec 2015 20:57:36 +0000
Message-ID: <11567.c163389692@nixpkgs.nixlore.dev>
In-Reply-To: <11567@nixpkgs.nixlore.dev>
References: <11567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11567#issuecomment-163389692
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin thanks, I'll have a look at them as well. There are quite some Python applications/packages out there that are outside of `python-modules/` and `python-packages.nix`.

Note thata it is also important to distinguish between a library and an application. In most cases, it is sufficient to have the application for only one Python version (generally 2.7), and moving it then into `python-packages.nix` is not necessary. In other cases you do want it for several versions (example: `ipython`).
