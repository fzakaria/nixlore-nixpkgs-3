From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord-phoenix{,-canary,-development,-ptb,-stable}: init
Date: Mon, 14 Dec 2026 22:59:21 +0000
Message-ID: <600743.c7716757249@nixpkgs.nixlore.dev>
In-Reply-To: <600743@nixpkgs.nixlore.dev>
References: <600743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600743#issuecomment-7716757249
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214225921.tcredlczdWGpaDlDUvi0m4WVmY9OKojdeVvOTtTL9SQ@z>

> bwrap on the fhs version should probably pass through /etc/localtime. Testing this, I get a bug where the TZ defaults to America/New_York

Should be fixed now
