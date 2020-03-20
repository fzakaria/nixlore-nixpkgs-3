From: "lightdiscord" <lightdiscord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hercules: init at 3.13 (attempt 2)
Date: Fri, 20 Mar 2020 01:05:43 +0000
Message-ID: <79069.c601484457@nixpkgs.nixlore.dev>
In-Reply-To: <79069@nixpkgs.nixlore.dev>
References: <79069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79069#issuecomment-601484457
X-GitHub-Login: lightdiscord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HTTP url seems to work with the bot.
For example [here](https://github.com/NixOS/nixpkgs/blob/fb170183c4099bcd9332f321b9f4e28fd3eeac8e/pkgs/tools/networking/davix/default.nix#L13) is an HTTP url and [here](https://github.com/NixOS/nixpkgs/pull/69516) is the PR and it seems the bot (ofborg) works fine.

The problem may come because you're using `builtins.fetchurl` instead of `pkgs.fetchurl` ?
