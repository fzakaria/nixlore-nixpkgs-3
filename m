From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Fri, 08 Mar 2019 20:22:49 +0000
Message-ID: <57027.c471064299@nixpkgs.nixlore.dev>
In-Reply-To: <57027@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#issuecomment-471064299
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up: gnome-shell tends to crash a bunch due to this: [#1027](https://gitlab.gnome.org/GNOME/gnome-shell/issues/1027). We could pick [!450](https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/450), but I can't imagine the fix won't hit 3.32. 

Edit: it's going in https://mail.gnome.org/archives/release-team/2019-March/msg00050.html
