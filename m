From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fvwm: 2.6.7 -> 2.6.8
Date: Mon, 11 Jun 2018 21:10:56 +0000
Message-ID: <41565.c396388538@nixpkgs.nixlore.dev>
In-Reply-To: <41565@nixpkgs.nixlore.dev>
References: <41565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41565#issuecomment-396388538
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edanaher thanks for testing.

> is there a way to prevent X from restarting (and just keep running the old fvwm until X restarts for some other reason)? 

None that I'm aware of, unfortunately.

> warn what services will be restarted by a nixos-rebuild upgrade

You can test that with `nixos-rebuild dry-activate`, see `nixos-rebuild(8)`

> We should probably be pulling in python3 for this, but given that it currently doesn't work in fvwm 2.6.7, it can be a separate PR.

Agreed.
