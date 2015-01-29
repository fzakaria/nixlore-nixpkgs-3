From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Creating a package that add a console keymap
Date: Thu, 29 Jan 2015 15:47:44 +0000
Message-ID: <6060.c72047083@nixpkgs.nixlore.dev>
In-Reply-To: <6060@nixpkgs.nixlore.dev>
References: <6060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6060#issuecomment-72047083
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That dvorak isn't included in the standard available keymaps in the option `i18n.consoleKeyMap` in configuration.nix? I'm using `i18n.consoleKeyMap = "colemak/en-latin9";`, so I think dvorak variants should be there as well.
