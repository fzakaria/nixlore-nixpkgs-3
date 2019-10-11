From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: add systemd-importd
Date: Fri, 11 Oct 2019 12:12:46 +0000
Message-ID: <70352.c541038723@nixpkgs.nixlore.dev>
In-Reply-To: <70352@nixpkgs.nixlore.dev>
References: <70352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70352#issuecomment-541038723
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @edolstra it's possible to set ncurses as pinentry for GPG. No GUI needed.

That's not the point: pinentry still pulls GTK+ into the closure. Or you disable at compile time, but then GUI users suffer.

> Only for those who use gpg, and then it's about +10Mbyte. 

Well bloat happens 10 MB at a time. But I don't really object to gpg in itself, the issue is everything else it drags in.
