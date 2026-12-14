From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord-phoenix{,-canary,-development,-ptb,-stable}: init
Date: Mon, 14 Dec 2026 22:24:28 +0000
Message-ID: <600743.c7715926367@nixpkgs.nixlore.dev>
In-Reply-To: <600743@nixpkgs.nixlore.dev>
References: <600743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600743#issuecomment-7715926367
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214222428.G-sl8H5wHupjnFvgkBowSCGYrn0LluR3fnWeLfkvcEo@z>

bwrap on the fhs version should probably pass through /etc/localtime. Testing this, I get a bug where the TZ defaults to America/New_York
