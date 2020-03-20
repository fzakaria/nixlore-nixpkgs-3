From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.36
Date: Fri, 20 Mar 2020 18:44:43 +0000
Message-ID: <81626.c601856725@nixpkgs.nixlore.dev>
In-Reply-To: <81626@nixpkgs.nixlore.dev>
References: <81626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81626#issuecomment-601856725
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Been running on this PR for the last 2 days. I've noticed two things :

 - After being on a wayland session, if I logout and I choose `Gnome on Xorg` it crahses with the Gnome screen that forces logout (with the dead computer icon). I have to reboot to switch to Xorg (where are located the logs when such crashes occur ?).
 - Sometime there is no "logout" item in the menu "Power off / Log out". It's completly random, I could not find a pattern to reproduce it yet.

Both issues could not be reproduced under 3.34.

Let me know if I can provide more details !
