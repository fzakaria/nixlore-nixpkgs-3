From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox/thunderbird: no applications are offered to open downloaded files
Date: Sun, 06 Dec 2015 17:28:07 +0000
Message-ID: <11355.c162330587@nixpkgs.nixlore.dev>
In-Reply-To: <11355@nixpkgs.nixlore.dev>
References: <11355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11355#issuecomment-162330587
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Mozilla](https://bugzilla.mozilla.org/show_bug.cgi?id=694870) uses a [Gnome API](https://developer.gnome.org/gio/stable/GAppInfo.html). I have Gnome installed and it seems to work OK (not great, it seems to default to using gnome applications instead of kde, even when I'm running kde). Maybe it uses a cache which is created by gnome-shell.
