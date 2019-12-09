From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/slim: remove
Date: Mon, 09 Dec 2019 05:18:13 +0000
Message-ID: <73251.c563067691@nixpkgs.nixlore.dev>
In-Reply-To: <73251@nixpkgs.nixlore.dev>
References: <73251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73251#issuecomment-563067691
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that it is not actually unmaintaned since Gentoo guys maintain it in https://gitweb.gentoo.org/repo/gentoo.git/tree/x11-misc/slim/files.

I mentioned that Gentoo had patches from certain places, we haven't identify their sources or authorship.
My initial assumption is that they're patches left behind from various efforts to fix certain things about slim. A distro carrying patches doesn't connotate the intrinsically different type of maintenance slim needs, a developer and proper systemd support. I would mention that it's more reasonable to remove something when alternatives exist, but it stands you weren't pleased with that reasoning https://github.com/NixOS/nixpkgs/pull/30890.

---

Also, a display-manager is a much different kind of software than the examples you've mentioned.
You can say certain software requires different types of effort in upkeep. I'm easily convinced it's much more difficult than an emacs mirror mode or a Firefox plugin. I'm thinking of security too.
