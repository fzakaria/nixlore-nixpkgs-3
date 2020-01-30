From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm can't start a GNOME wayland session
Date: Thu, 30 Jan 2020 14:55:07 +0000
Message-ID: <56342.c580291075@nixpkgs.nixlore.dev>
In-Reply-To: <56342@nixpkgs.nixlore.dev>
References: <56342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56342#issuecomment-580291075
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I forgot to mention how when I tested, I worked around the duplicate session name bug (which plasma5 actually compensates for in sddm, gnome could do similar).
I removed the xsessions from gnome-session in testing to be sure.
