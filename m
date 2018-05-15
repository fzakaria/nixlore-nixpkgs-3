From: "nesnera" <nesnera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doesn't work autologin with Gnome 3
Date: Tue, 15 May 2018 08:45:48 +0000
Message-ID: <40178.c389091406@nixpkgs.nixlore.dev>
In-Reply-To: <40178@nixpkgs.nixlore.dev>
References: <40178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40178#issuecomment-389091406
X-GitHub-Login: nesnera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. @hedning is right. If delay settings is commented, Gnome starts well and works at tty7. At tty2 and  5 are terminals.
Gnome was at tt3 in my latest experiment with delay. I can see two attempts start Gnome after login screen was displayed. Very deterministic ;-D
