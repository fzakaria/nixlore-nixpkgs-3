From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlroots: 0.5.0 -> 0.6.0
Date: Tue, 04 Jun 2019 12:12:25 +0000
Message-ID: <60894.c498645273@nixpkgs.nixlore.dev>
In-Reply-To: <60894@nixpkgs.nixlore.dev>
References: <60894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60894#issuecomment-498645273
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is Waybar still actually broken with 0.6.0?

Oh, I forgot to remove that note. I later realized that I didn't pay enough attention to the log and I didn't know that Waybar depends on Sway, so I was actually still seeing the build failure for Sway and not Waybar :o

> Is it time to merge this, especially since Sway 1.1 is out?

Yeah, but @Synthetica9 already opened an additional PR (#62608) which also contains the Sway update so I should probably close this PR now...
