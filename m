From: "multani" <multani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Sonata music player (MPD client)
Date: Sun, 31 Jan 2016 21:24:18 +0000
Message-ID: <12720.c177616567@nixpkgs.nixlore.dev>
In-Reply-To: <12720@nixpkgs.nixlore.dev>
References: <12720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12720#issuecomment-177616567
X-GitHub-Login: multani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sonata doesn't use dconf nor GSettings directly, but it does use some of the "high-level" feature of Gtk which may use these libraries, although I can't see this in the documentation (I'm thinking of `GtkApplication` especially).
