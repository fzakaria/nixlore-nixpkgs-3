From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacefm: sudo and gksu fixes #15758 and license update
Date: Sun, 03 Jul 2016 13:38:06 +0000
Message-ID: <16650.c230153886@nixpkgs.nixlore.dev>
In-Reply-To: <16650@nixpkgs.nixlore.dev>
References: <16650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16650#issuecomment-230153886
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RamKromberg tested? After last update: if its enabled and not installed to user space then it must work?

I'm not exactly sure what it is you're asking. So to be clear, putting _programs.spacefm.enable = true;_ in _configuration.nix_ is the same as adding _pkgs.spaceFM_ to _environment.systemPackages_ and defining a _spacefm.conf_ file.

That's to say, even if the user doesn't have spaceFM installed locally, it's still provided by the system environment if enabled.

I've tested this and it works.

@jagajaga
