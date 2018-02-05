From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate GNOME wayland support
Date: Mon, 05 Feb 2018 16:03:50 +0000
Message-ID: <32806.c363130354@nixpkgs.nixlore.dev>
In-Reply-To: <32806@nixpkgs.nixlore.dev>
References: <32806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32806#issuecomment-363130354
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be worth trying to remove any lingering  `/tmp/.X11-unix/X*` sockets. After doing that I'm able to log in with GDM, though had to try 2-3 times. This is outside of a vm, using the `wayland-tryouts` branch with the `TYPE=Application` change on top.
