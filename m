From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sway: 1.2 -> 1.4, wlroots: 0.8.1 -> 0.10.0
Date: Thu, 02 Jan 2020 09:39:26 +0000
Message-ID: <76787.c570157333@nixpkgs.nixlore.dev>
In-Reply-To: <76787@nixpkgs.nixlore.dev>
References: <76787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76787#issuecomment-570157333
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we add grimshot like we've added swaybg in the wrapper ? Maybe add a flag specifically for enabling it ? Maybe we could add a flag also for swaybg, wdyt ?

I think we should add those by default for convenience. I originally added `swaybg` to the module after I was fairly confused why `swaybg` didn't work. In case of a too bloated closure size we could add e.g. a `minimal` flag (or a `sway-minimal`).
