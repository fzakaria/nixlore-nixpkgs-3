From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS has gid-uid collisions in modules/misc/ids.nix
Date: Sat, 23 Aug 2014 10:35:34 +0000
Message-ID: <3727.c53149285@nixpkgs.nixlore.dev>
In-Reply-To: <3727@nixpkgs.nixlore.dev>
References: <3727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3727#issuecomment-53149285
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gitolite is a user while firebird is a group, though having the same id. Is that a problem?
Same goes for unifi-docker and tss-dhcpd.
