From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msmtp: Configure sysconfdir to point to /etc
Date: Mon, 21 Jan 2019 03:15:47 +0000
Message-ID: <54316.c455936020@nixpkgs.nixlore.dev>
In-Reply-To: <54316@nixpkgs.nixlore.dev>
References: <54316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54316#issuecomment-455936020
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> --sysconfdir=/etc seems like a common pattern

It blows up spectacularly if the ```installPhase``` tries to put something in there of course which is the reason it's not part of the standard builder.
