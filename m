From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ntopng: 2.0 -> 3.8
Date: Wed, 06 Nov 2019 00:54:21 +0000
Message-ID: <72862.c550091560@nixpkgs.nixlore.dev>
In-Reply-To: <72862@nixpkgs.nixlore.dev>
References: <72862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72862#issuecomment-550091560
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried, or taken a look at, the ntopng nixos module (`./nixos/modules/services/networking/ntopng.nix`)?  Does it need any changes?

I ask because it mentions redis used for persistent storage, which maybe is something mariadb is used for?

Anyway someone should vet the nixos module before moving ahead with this.  Shouldn't be anything tricky but I can't say without bouncing into the code/changes/etc.
Maybe it's time for a ntopng nixos test to help? :grin:
