From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nox is broken
Date: Sun, 25 Jun 2017 16:30:11 +0000
Message-ID: <26843.c310912858@nixpkgs.nixlore.dev>
In-Reply-To: <26843@nixpkgs.nixlore.dev>
References: <26843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26843#issuecomment-310912858
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so I *should* have the same

Just check it, its `/nix/store/m40bs31r7f2bzkzvz2v04h3jzxavzgk2-nox-0.0.5`.

Otherwise, it seems to be an impurity. Do you have a user site-packages folder where you installed items in? `~/.local/lib/pythonX.X/`

https://github.com/NixOS/nixpkgs/issues/26846
