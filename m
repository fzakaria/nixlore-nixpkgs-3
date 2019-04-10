From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tahoe-lafs: clean up inputs
Date: Wed, 10 Apr 2019 16:48:57 +0000
Message-ID: <59231.c481771243@nixpkgs.nixlore.dev>
In-Reply-To: <59231@nixpkgs.nixlore.dev>
References: <59231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59231#issuecomment-481771243
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which git revision of nixpkgs are you using?

Using nixpkgs-unstable channel.  This seems to be at 19.09pre174594.0c0954781e2

> I wouldn't think so. I suggest you run `nix-build -A tahoe-lafs` and check if that works.

I got a checkout of nixpkgs and ran this.  It succeeds just by fetching from the binary cache.  Not sure how to force it to try actually building locally.
