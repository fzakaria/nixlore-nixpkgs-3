From: "bugworm" <bugworm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KWin cannot find installed scripts
Date: Mon, 01 May 2017 17:58:57 +0000
Message-ID: <22886.c298388103@nixpkgs.nixlore.dev>
In-Reply-To: <22886@nixpkgs.nixlore.dev>
References: <22886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22886#issuecomment-298388103
X-GitHub-Login: bugworm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm. Tried to install with `plasmapkg2`, it install script to `~/.local/share/` while on other distro it was on `~/.local/share/kwin/scripts/`. Tried to place it manually, still not working
