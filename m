From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] enlightenment, gnome3, mate: fix XDG_MENU_PREFIX
Date: Sun, 24 Dec 2017 21:59:39 +0000
Message-ID: <33037.r85449065@nixpkgs.nixlore.dev>
In-Reply-To: <33037@nixpkgs.nixlore.dev>
References: <33037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33037#pullrequestreview-85449065
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

For GNOME, the menus are stored in `${gnome3.gnome-menus}/etc/xdg/menus/gnome-applications.menu` (not sure if it is actually used) and I did not find any mentions without the dash, changing the prefix should therefore be fine. Unless someone actually uses such file in their profile, but then I would expect a bug report for this.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
