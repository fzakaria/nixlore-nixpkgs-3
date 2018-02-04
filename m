From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate GNOME wayland support
Date: Sun, 04 Feb 2018 12:33:27 +0000
Message-ID: <32806.c362903436@nixpkgs.nixlore.dev>
In-Reply-To: <32806@nixpkgs.nixlore.dev>
References: <32806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32806#issuecomment-362903436
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested out @samdroid-apps `Application` change (on top of the `wayland-tryouts` branch), which didn't work on the first try. So started gnome-shell up manually in wayland from a tty to get a better environment to debug from. Logging in through gdm then worked for some weird reason.

Edit: did a reboot and managed to reproduce it, posting from wayland logged in through gdm with screenlock working :)
