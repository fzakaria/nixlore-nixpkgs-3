From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: 0.4.5 -> 0.5.2
Date: Thu, 26 Jan 2017 08:51:41 +0000
Message-ID: <22168.r18574920@nixpkgs.nixlore.dev>
In-Reply-To: <22168@nixpkgs.nixlore.dev>
References: <22168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22168#pullrequestreview-18574920
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

exec = name; to exec = "rambox"; at https://github.com/phryneas/nixpkgs/blob/947d862f92e1b5b1ce0be111968ef63d507d51cf/pkgs/applications/networking/instant-messengers/rambox/default.nix#L18 so menu item will work
