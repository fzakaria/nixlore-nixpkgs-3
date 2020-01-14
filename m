From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: imv fails to build on aarch64 (due to freeimage vendoring libpng)
Date: Tue, 14 Jan 2020 02:14:26 +0000
Message-ID: <77653.c573966202@nixpkgs.nixlore.dev>
In-Reply-To: <77653@nixpkgs.nixlore.dev>
References: <77653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77653#issuecomment-573966202
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to have fixed this by patching libpng inside of the freeimage source using the same patch as the `libpng` derivation.. I'm just debating whether or not to allow it to be toggle-able as it is in the libpng derivation.
