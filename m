From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lifelines: init at unstable-2019-05-07
Date: Tue, 13 Jun 2017 11:58:56 +0000
Message-ID: <26537.c308093499@nixpkgs.nixlore.dev>
In-Reply-To: <26537@nixpkgs.nixlore.dev>
References: <26537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26537#issuecomment-308093499
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing to consider is that if you intend to drop the `unstable` suffix once upstream makes a new release, somebody who installed the unstable package would not receive the update via ordinary package upgrade, because they'll be considered different packages. It's probably more appropriate to use the pre-release naming pattern here. I think the intent behind `unstable` really is for situations where you'd carry both a stable and an unstable variant over time.
