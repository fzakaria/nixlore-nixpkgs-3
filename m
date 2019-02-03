From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway-beta: 1.0-beta.2 -> 1.0-rc1
Date: Sun, 03 Feb 2019 14:53:29 +0000
Message-ID: <55117.c460058506@nixpkgs.nixlore.dev>
In-Reply-To: <55117@nixpkgs.nixlore.dev>
References: <55117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55117#issuecomment-460058506
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the current status of sway on nixos?

We have two modules for `sway` (0.x) and `sway-beta` (1.x), both should be usable (personally, I prefer `sway-beta`).

> I remember that there is an overlay for sway? Is that needed?

Only if you want to have the most recent version and a few extra packages for Wayland that aren't in nixpkgs yet (AFAIK/IIRC).

> Could I run the rc as a daily driver?

Not sure, I didn't have any problems so far (no crashes or major bugs) but that probably depends on your hardware and applications. I assume it isn't as stable as `i3` ATM (still use that on my laptop with very high uptimes) but it seems very promising so far :)
