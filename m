From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: make GTK depend on gsettings_desktop_schemas
Date: Sun, 26 Nov 2017 07:01:03 +0000
Message-ID: <31891.c346988959@nixpkgs.nixlore.dev>
In-Reply-To: <31891@nixpkgs.nixlore.dev>
References: <31891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31891#issuecomment-346988959
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do you propagate this dependency from GTK and not from some Gnome package? (glib?) AFAIK GTK applications can not use GSettings without compiling with it.
