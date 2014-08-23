From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS has gid-uid collisions in modules/misc/ids.nix
Date: Sat, 23 Aug 2014 10:43:28 +0000
Message-ID: <3727.c53149420@nixpkgs.nixlore.dev>
In-Reply-To: <3727@nixpkgs.nixlore.dev>
References: <3727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3727#issuecomment-53149420
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> gitolite is a user while firebird is a group, though having the same id. Is that a problem?
> Same goes for unifi-docker and tss-dhcpd.

Pure uid or gid collision wouldn't even happen…

There is a recommendation to avoid gid-uid collisions in the file.
