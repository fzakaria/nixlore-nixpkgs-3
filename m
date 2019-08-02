From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arc-theme depends on gnome-shell
Date: Fri, 02 Aug 2019 20:29:19 +0000
Message-ID: <65779.c517834771@nixpkgs.nixlore.dev>
In-Reply-To: <65779@nixpkgs.nixlore.dev>
References: <65779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65779#issuecomment-517834771
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> looks like it wants it formatted like `3.32.2` and then strips the last number in [this](https://github.com/NicoHood/arc-theme/blob/master/m4/arc-gnome-shell.m4#L31-L36)

Good, then we probably don't have to do anything extra.
