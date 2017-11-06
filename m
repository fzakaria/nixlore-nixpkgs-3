From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: 6.8 -> 8.0
Date: Mon, 06 Nov 2017 01:36:20 +0000
Message-ID: <31298.c342024527@nixpkgs.nixlore.dev>
In-Reply-To: <31298@nixpkgs.nixlore.dev>
References: <31298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31298#issuecomment-342024527
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe, I didn't look into the details.

I think the best approach would be to start with getting it working with all the exact same dependencies, just build by nix. From there its trivial to switch out different dependencies and test what is working.
