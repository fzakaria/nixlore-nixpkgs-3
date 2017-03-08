From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msmtp: 1.6.4 -> 1.6.6 and make it nix friendly
Date: Wed, 08 Mar 2017 08:04:29 +0000
Message-ID: <23265.c284973776@nixpkgs.nixlore.dev>
In-Reply-To: <23265@nixpkgs.nixlore.dev>
References: <23265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23265#issuecomment-284973776
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jwiegley - should be OK now. I've changed msmtp to use ```netcat-gnu``` instead to avoid the ```libbsd``` dependency.
