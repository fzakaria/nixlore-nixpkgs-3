From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roon-server: init at 100600401
Date: Sun, 23 Jun 2019 23:33:20 +0000
Message-ID: <63551.c504797562@nixpkgs.nixlore.dev>
In-Reply-To: <63551@nixpkgs.nixlore.dev>
References: <63551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63551#issuecomment-504797562
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I'm not super familiar with DynamicUser so let me know if I've missed anything.

That looks pretty good - I don't use roon so I can't test it out but if it runs with DynamicUser, that's great.

One thing on the nixos module though - it's always a good idea to add an ```openFirewall``` (default to false) that opens the required ports.
