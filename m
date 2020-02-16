From: "Elv13" <Elv13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Awesome window manager can't load GTK+3 introspection
Date: Sun, 16 Feb 2020 03:11:34 +0000
Message-ID: <75410.c586663759@nixpkgs.nixlore.dev>
In-Reply-To: <75410@nixpkgs.nixlore.dev>
References: <75410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75410#issuecomment-586663759
X-GitHub-Login: Elv13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `--version` issue looks like a `LUA_PATH` / `LUA_CPATH` more than anything. I guess LGI is installed using luarocks? As for the GTK issue itself, is it causing any side effects? AwesomeWM doesn't use GTK+ beside one theme that pulls it to auto-update its color palette.
