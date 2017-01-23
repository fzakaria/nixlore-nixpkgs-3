From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: Move packages from all-packages.nix to python-packages.nix
Date: Mon, 23 Jan 2017 19:52:34 +0000
Message-ID: <11567.c274597815@nixpkgs.nixlore.dev>
In-Reply-To: <11567@nixpkgs.nixlore.dev>
References: <11567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11567#issuecomment-274597815
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A little update.

As far as I know all Python libraries are now called via `python-packages.nix`. Therefore I am closing this issue. Furthermore. when adding now or updating current libraries we should indeed put the expressions in separate files in `python-modules.nix` and call them via `python-packages.nix`. During the last year the `python-packages.nix` file has grown quite a bit...
