From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gns3: Fix python package not being pinned
Date: Fri, 17 Jan 2020 22:24:54 +0000
Message-ID: <77701.r344874020@nixpkgs.nixlore.dev>
In-Reply-To: <77701@nixpkgs.nixlore.dev>
References: <77701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77701#pullrequestreview-344874020
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The current state LGTM, so I'll already merge it, but of course I'm still open to discussing additional changes, if you want to change something else (e.g. regarding the `aiohttp` pining) ;)

Anyway, thanks for the PR :) The current pinning should now work as expected when using overlays.

Reviewed-by: primeos <primeos@users.noreply.github.com>
