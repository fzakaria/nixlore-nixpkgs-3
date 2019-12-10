From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-desktop: 3.34.1 -> 3.34.2
Date: Tue, 10 Dec 2019 19:42:00 +0000
Message-ID: <75226.r330096082@nixpkgs.nixlore.dev>
In-Reply-To: <75226@nixpkgs.nixlore.dev>
References: <75226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75226#pullrequestreview-330096082
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* changes: https://ftp.gnome.org/pub/GNOME/sources/gnome-desktop/3.34/gnome-desktop-3.34.2.news
    * curiously there is a new API, even though it is a patch version, apparently it is needed to fix some bugs in GNOME Shell https://gitlab.gnome.org/GNOME/gnome-desktop/merge_requests/58#note_660702
* `nix-build -A gnome3.nautilus -A epiphany -A gnome3.gnome-font-viewer -A gnome3.eog -A gnome3.evince -A pantheon.gala` succeeded.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
