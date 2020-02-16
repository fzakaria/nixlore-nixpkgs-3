From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.03] brightnessctl: Add systemd support (backport)
Date: Sun, 16 Feb 2020 23:39:22 +0000
Message-ID: <80215.r359439359@nixpkgs.nixlore.dev>
In-Reply-To: <80215@nixpkgs.nixlore.dev>
References: <80215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80215#pullrequestreview-359439359
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Typically a change that would cause a users configuration to fail to build in the stable release and require migration steps isn't the best. But it actually seems mostly harmless, but me investigating into dbus stuff in NixOS https://github.com/NixOS/nixpkgs/pull/79663#issuecomment-584387517 could be concerning.

It's still a :+1: though.

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
