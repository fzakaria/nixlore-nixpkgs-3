From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.34
Date: Mon, 30 Sep 2019 17:12:47 +0000
Message-ID: <68608.c536658736@nixpkgs.nixlore.dev>
In-Reply-To: <68608@nixpkgs.nixlore.dev>
References: <68608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68608#issuecomment-536658736
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right, could've worded that better. Is there any problem putting all the binaries in `glib.bin`, that should serve the same purpose as putting some of them in `dev` right? (apart from exposing some perhaps not super useful binaries to the users path)

Some packages depend on things in `glib.bin` but not on Python. This would increase closure for them. But maybe it is reasonable cost for simplification of `glib` package.
