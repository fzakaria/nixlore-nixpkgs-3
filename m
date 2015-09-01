From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing can't start because it can't find its binary
Date: Tue, 01 Sep 2015 18:07:07 +0000
Message-ID: <9596.c136814521@nixpkgs.nixlore.dev>
In-Reply-To: <9596@nixpkgs.nixlore.dev>
References: <9596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9596#issuecomment-136814521
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Syncthing isn't supposed to build with go 1.5 at this point AFAICT. I didn't do the update to .22 but when I tried to prepare .23 today I noticed that the default changed and started using 1.4 explicitly.

Unfortunately there's other stuff (psutils) broken at the moment for me on OS X so I wasn't able to wrap this up today.
