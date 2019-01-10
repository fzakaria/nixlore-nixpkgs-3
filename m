From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: fix segfaults when opening dialogs
Date: Thu, 10 Jan 2019 10:35:43 +0000
Message-ID: <53736.c453049011@nixpkgs.nixlore.dev>
In-Reply-To: <53736@nixpkgs.nixlore.dev>
References: <53736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53736#issuecomment-453049011
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going off @Mic92's bug report, which matches the upstream issue well: https://gitlab.gnome.org/GNOME/gtk/issues/1523

I haven't tested it myself, but yeah, if it's not happening consistently staging is probably fine.
