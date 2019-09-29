From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.34
Date: Sun, 29 Sep 2019 09:30:55 +0000
Message-ID: <68608.c536274156@nixpkgs.nixlore.dev>
In-Reply-To: <68608@nixpkgs.nixlore.dev>
References: <68608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68608#issuecomment-536274156
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if unsetting `NO_AT_BRIDGE=1` could cause problems on hydra @jtojnar .
> I recall there being issues there when it wasn't set

I based this on the following lines in changelogs:

* https://gitlab.gnome.org/GNOME/libdazzle/blob/3.34.0/NEWS#L7
* https://gitlab.gnome.org/GNOME/gtksourceview/blob/4.4.0/NEWS#L3
