From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to add my .vimrc straight to config file?
Date: Fri, 23 Jun 2017 11:06:47 +0000
Message-ID: <26754.c310638252@nixpkgs.nixlore.dev>
In-Reply-To: <26754@nixpkgs.nixlore.dev>
References: <26754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26754#issuecomment-310638252
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose I could write the muttrc to /etc then symlink muttrc command to muttrc -F /etc/muttrc

Not every program has the option to pass the configuration file though.

Is there someway in nix to set symlinks within the system configuration?
