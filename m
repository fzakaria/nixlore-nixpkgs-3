From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd ignoring special prefixes
Date: Wed, 04 Mar 2020 15:25:46 +0000
Message-ID: <81727.c594598897@nixpkgs.nixlore.dev>
In-Reply-To: <81727@nixpkgs.nixlore.dev>
References: <81727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81727#issuecomment-594598897
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemd` from nixpkgs is not expected to work on other distros at all. Additionally, you're probably still running your distro's systemd (because everything would AFAIK break horribly otherwise) and only using `systemctl` from nixpkgs's systemd to talk to it.
