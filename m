From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver.extraLayouts aren't honored by GNOME 3
Date: Fri, 27 Dec 2019 23:00:09 +0000
Message-ID: <76590.c569360440@nixpkgs.nixlore.dev>
In-Reply-To: <76590@nixpkgs.nixlore.dev>
References: <76590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76590#issuecomment-569360440
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stopgap solution that doesn't require rebuilding as many derivations in NUR if anyone needs it.
https://github.com/lourkeur/nur-expressions/blob/master/modules/gnome3-fix-extra-layouts.nix
