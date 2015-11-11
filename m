From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update comment for gdm service.
Date: Wed, 11 Nov 2015 09:05:08 +0000
Message-ID: <10955.c155709682@nixpkgs.nixlore.dev>
In-Reply-To: <10955@nixpkgs.nixlore.dev>
References: <10955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10955#issuecomment-155709682
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only a couple of nitpicks:
- With "desktops other than gnome". GDM IS a "display manager".
- Gnome -> GNOME

@vcunat I never tested gdm with other desktops. GNOME works fine with other display managers, I've tested it several times. The gnome3 test in hydra uses slim for example.
