From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: update generated runtime dependencies
Date: Sun, 03 May 2020 19:31:37 +0000
Message-ID: <86358.c623167707@nixpkgs.nixlore.dev>
In-Reply-To: <86358@nixpkgs.nixlore.dev>
References: <86358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86358#issuecomment-623167707
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why don't we use the `steamrt-images` snapshots hosted here: https://repo.steampowered.com/steamrt-images-scout/snapshots/

It should be a lot easier to maintain going forward, as we would just dump the image in a directory instead of needing to fetch each steamrt package individually.
