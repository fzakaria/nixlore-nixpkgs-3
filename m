From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ghidra: improvements
Date: Sun, 07 Apr 2019 01:39:04 +0000
Message-ID: <58453.c480551267@nixpkgs.nixlore.dev>
In-Reply-To: <58453@nixpkgs.nixlore.dev>
References: <58453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58453#issuecomment-480551267
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not abandoned this, it has just been more difficult than I expected and I've been otherwise busy.
Someone helped me by cannibalizing the plugin system from idris, I have my own implementation attempting to use makeScope, that doesnt work yet. I'm blocked on my poor understanding (and confusion stacked on confusion) of how makeScope and related things work.

The plugin system allows using plugins from an in-tree plugin specification attrset, as well as using overrides to attach additional plugins that may not be in-tree.
