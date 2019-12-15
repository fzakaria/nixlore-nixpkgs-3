From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkwave: build with gtk3
Date: Sun, 15 Dec 2019 00:16:54 +0000
Message-ID: <75657.r332237654@nixpkgs.nixlore.dev>
In-Reply-To: <75657@nixpkgs.nixlore.dev>
References: <75657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75657#pullrequestreview-332237654
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

See https://nixos.org/nixpkgs/manual/#sec-language-gnome.
You need to add `wrapGAppsHook` and `glib`.
