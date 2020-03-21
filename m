From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch causes my gnome wayland session to restart
Date: Sat, 21 Mar 2020 18:25:26 +0000
Message-ID: <71818.c602083407@nixpkgs.nixlore.dev>
In-Reply-To: <71818@nixpkgs.nixlore.dev>
References: <71818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71818#issuecomment-602083407
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have these session restarts after I installed and used GDM as a display/login manager. But I use sway as a graphical session and I'm able to switch back to the old session, running on a different tty. I would be glad that propably the GDM service won't be restarted with ``nixos-rebuild --switch``.
