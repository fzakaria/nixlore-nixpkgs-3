From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mousetweaks: init at 3.32.0
Date: Wed, 24 Apr 2019 22:55:06 +0000
Message-ID: <60176.c486457517@nixpkgs.nixlore.dev>
In-Reply-To: <60176@nixpkgs.nixlore.dev>
References: <60176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60176#issuecomment-486457517
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use patch with `substituteAll`:

https://github.com/NixOS/nixpkgs/blob/12b82b1a06f106740da0fa0d290b817b494a1fd2/pkgs/desktops/gnome-3/core/gnome-control-center/default.nix#L39-L47
