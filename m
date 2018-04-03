From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Updates gstreamer and plugins to 1.14.0
Date: Tue, 03 Apr 2018 12:11:26 +0000
Message-ID: <38149.c378227990@nixpkgs.nixlore.dev>
In-Reply-To: <38149@nixpkgs.nixlore.dev>
References: <38149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38149#issuecomment-378227990
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar `webkitgtk` compiles and also `gnome-music`. I can't run `gnome-music`, because it crashes with:
`ERROR  Cannot connect to tracker, error 'tracker_sparql_error-quark: Failed to load SPARQL backend: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.Tracker1 was not provided by any .service files (6)'\Exiting`

I think this error occurs, because I don't have any gnome services running. (I'm using KDE)
