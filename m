From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome: Fix the issue `Using the 'memory' GSettings backend issue`
Date: Mon, 24 Jul 2017 03:25:17 +0000
Message-ID: <26113.c317310376@nixpkgs.nixlore.dev>
In-Reply-To: <26113@nixpkgs.nixlore.dev>
References: <26113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26113#issuecomment-317310376
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eqyiel I only fixed the issue for packages that I noticed had a missing dependency on dconf. This issue needs to be fixed on a per-package basis, so I guess there are still a lot of packages out there that also needs to be fixed.
