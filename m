From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/xdg: disable portals (again, again)
Date: Sun, 28 Jul 2019 17:11:32 +0000
Message-ID: <65449.c515779190@nixpkgs.nixlore.dev>
In-Reply-To: <65449@nixpkgs.nixlore.dev>
References: <65449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65449#issuecomment-515779190
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we have `GTK_USE_PORTAL` just be conditional on `xdg.extraPortals` being non-empty? That way we avoid another option.

Also, what's the rationale for having this off by default? All the other XDG things are on by default. Arguably they shouldn't be, but I'd prefer consistency if possible.
