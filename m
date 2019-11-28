From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: v243.3 -> v243.4
Date: Thu, 28 Nov 2019 10:34:17 +0000
Message-ID: <74207.c559438422@nixpkgs.nixlore.dev>
In-Reply-To: <74207@nixpkgs.nixlore.dev>
References: <74207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74207#issuecomment-559438422
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if this is properly supported at all.

Well, it's worked since #26608 ;)

> Does this mean this PR should be done differently?

I'm not sure, haven't looked at the actual code yet. I just wanted to correct the assumption that the timezone is always fixed on nixos for now :)

EDIT: Just saw that I introduced a test with the change, so if nixos/tests/timezone.nix still passes it should all be good.
