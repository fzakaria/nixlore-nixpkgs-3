From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a module for Emacs daemon
Date: Thu, 23 Jun 2016 15:27:03 +0000
Message-ID: <16356.c228087108@nixpkgs.nixlore.dev>
In-Reply-To: <16356@nixpkgs.nixlore.dev>
References: <16356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16356#issuecomment-228087108
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

does xdg autostart work without any Desktop Environment (say, with only i3 or xmonad installed)? Anyway I think the problems that it solves are exactly the same problems that are solved by running from inside a login shell (or is that not true)?

also, doesn't using a login shell remove the need for `source ${config.system.build.setEnvironment}`?
