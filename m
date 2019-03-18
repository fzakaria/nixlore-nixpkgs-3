From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: enable vaapi/hw-accel
Date: Mon, 18 Mar 2019 08:32:46 +0000
Message-ID: <57837.c473815617@nixpkgs.nixlore.dev>
In-Reply-To: <57837@nixpkgs.nixlore.dev>
References: <57837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57837#issuecomment-473815617
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added testing instructions to the OP with pre-built binaries so everyone can test without needing to build Chromium multiple times.

I also have this same PR but without Ozone and without the version bump: https://github.com/colemickens/nixpkgs/commits/chromium-upstream1. This resulted in new wrappers for stable/beta, and new wrappers/builds for dev/~~ozone~~. These are also cached per the instructions in the OP. Let me know if you'd like me to push this branch here instead.

Thanks @bendlas!
