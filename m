From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodiPlugins not working
Date: Wed, 05 Feb 2020 10:32:35 +0000
Message-ID: <74937.c582343460@nixpkgs.nixlore.dev>
In-Reply-To: <74937@nixpkgs.nixlore.dev>
References: <74937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74937#issuecomment-582343460
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace Is nix supposed to set that in my path or do I do it manually? It's not set as part of my PATH after installing.

Quoting myself

> in a wrapper script, and this directory has the tree of declared plugins.

That means that `kodi` the executable is actually a script that exports these environment variables and executes the real program.
