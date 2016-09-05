From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Fonts
Date: Mon, 05 Sep 2016 08:53:38 +0000
Message-ID: <13225.c244693857@nixpkgs.nixlore.dev>
In-Reply-To: <13225@nixpkgs.nixlore.dev>
References: <13225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13225#issuecomment-244693857
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm not 100% myself but i see 2 options:
- create new section between **8. File Systems** and **9. X Window System** called **Fonts**
- or add documentation to nixos options via `meta.doc`

in any case it would be wise to look into what fonts options we currently support -> https://github.com/NixOS/nixpkgs/tree/master/nixos/modules/config/fonts

i'm leaning more towards second option since i don't seem to see enough documentation being needed and i found documentation that we put into nixos options actually really gets read by ppl looking for specific stuff.

@siddharthist what is your opinion?
