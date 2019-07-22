From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Mon, 22 Jul 2019 15:42:02 +0000
Message-ID: <47764.c513845606@nixpkgs.nixlore.dev>
In-Reply-To: <47764@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#issuecomment-513845606
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should also set `services.xserver.xkbDir` to the newly patched one

I guess it's fine to include these configurations then, though I'm still not a fan of it :)
