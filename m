From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libnsgif needs to be exposed for other packages (imv)
Date: Sat, 08 Feb 2020 04:40:35 +0000
Message-ID: <79503.c583702164@nixpkgs.nixlore.dev>
In-Reply-To: <79503@nixpkgs.nixlore.dev>
References: <79503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79503#issuecomment-583702164
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, it looks like this was added to imv a long time ago, but imv recently switched to meson. Maybe we just didn't have GIF support in `imv` previously?

I'll look into this. It blocks me from upgrading `imv` to HEAD for `nixpkgs-wayland`.
