From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tlp: force necessary settings
Date: Sat, 29 Feb 2020 03:50:04 +0000
Message-ID: <81346.c592851229@nixpkgs.nixlore.dev>
In-Reply-To: <81346@nixpkgs.nixlore.dev>
References: <81346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81346#issuecomment-592851229
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before:
If someone attempts to set those it will blow up saying it's in conflict with TLP, they can then mkForce it and explode themselves.

After:
If someone attempts to set them TLP will mkForce over them and no one gets hurt.

And yes, you should definitely add yourself :D
