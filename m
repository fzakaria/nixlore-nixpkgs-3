From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: init at 81.0.4044.92-2
Date: Thu, 16 Jan 2020 17:15:53 +0000
Message-ID: <76082.c575253805@nixpkgs.nixlore.dev>
In-Reply-To: <76082@nixpkgs.nixlore.dev>
References: <76082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76082#issuecomment-575253805
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @LouisDK1 Yeah, in the latest update to this PR there's a separate `chromiumUngoogled` package available. I've been running it for about a week.

Awesome. I differently think this should get into the main repo.
Wouldn't it be a good idea to  add "enableParallelBuilding = true;" somewhere in common.nix to minimize build time?
EDIT 2: Parallel building already enabled using "ninja".
