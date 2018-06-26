From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer: Don't run graphical installer ISOs as root
Date: Tue, 26 Jun 2018 23:34:54 +0000
Message-ID: <42610.r132241193@nixpkgs.nixlore.dev>
In-Reply-To: <42610@nixpkgs.nixlore.dev>
References: <42610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42610#pullrequestreview-132241193
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

No resistence here. 

I don't think a gnome wayland session would have ever worked with root login if there ever was interest to have GNOME the default DE for the graphical installation media.

Other things are:

* perhaps a default password

* please remove `cd-dvd/installation-cd-graphical-kde-new-kernel.nix` here.
I don't think it's actually used for anything.
