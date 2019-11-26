From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: v243.3 -> v243.4
Date: Tue, 26 Nov 2019 08:03:43 +0000
Message-ID: <74207.c558509588@nixpkgs.nixlore.dev>
In-Reply-To: <74207@nixpkgs.nixlore.dev>
References: <74207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74207#issuecomment-558509588
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>IF you are referring to flokli/systemd@cc103c7 then that shouldn't matter for us since we disabled manual changing of timezones anyway.

Only if time.timeZone is set! Otherwise timezones can still be set using `timedatectl set-timezone`— I use this since I don't consider my laptop's current physical location as part of its config.
