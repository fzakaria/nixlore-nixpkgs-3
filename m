From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nix-env -i emacs" installs "emacs-2048-game-20151026.1433"
Date: Wed, 13 Jan 2016 11:23:47 +0000
Message-ID: <12353.c171259473@nixpkgs.nixlore.dev>
In-Reply-To: <12353@nixpkgs.nixlore.dev>
References: <12353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12353#issuecomment-171259473
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also related to the talked-about _name -> attribute name_ transition. Apart from that, name is IMO only useful for nix-env to decide whether to upgrade or install the package.
