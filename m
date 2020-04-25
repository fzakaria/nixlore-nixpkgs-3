From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd ignoring special prefixes
Date: Sat, 25 Apr 2020 10:03:44 +0000
Message-ID: <81727.c619354653@nixpkgs.nixlore.dev>
In-Reply-To: <81727@nixpkgs.nixlore.dev>
References: <81727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81727#issuecomment-619354653
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@evanjs there shouldn't be any problem with that (this seems to be used by `modules/services/misc/tiddlywiki.nix` in fact). I think this issue is more a case of confusion with where @brano543's systemd is coming from.

@brano543 yes, install a newer version of systemd from your distribution and reboot. If there is none, you may need to perform a distribution upgrade.
