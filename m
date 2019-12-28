From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: display manager integration fails with gdm
Date: Sat, 28 Dec 2019 14:33:29 +0000
Message-ID: <76576.c569422101@nixpkgs.nixlore.dev>
In-Reply-To: <76576@nixpkgs.nixlore.dev>
References: <76576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76576#issuecomment-569422101
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the information @hedning. If `gnome-shell` is mandatory for `GDM`, maybe we could add an option to hide some entries, this way we could keep it clean. For instance, we should unhide these entries only if :
 - User unhides it
 - User explicitly enable Gnome 3 desktops

What do you think of this ? I will start to work on a PR for this unless you think there is a better way ?
