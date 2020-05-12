From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.h2: 3.1.1 -> 3.2.0
Date: Tue, 12 May 2020 18:19:18 +0000
Message-ID: <87343.r410305495@nixpkgs.nixlore.dev>
In-Reply-To: <87343@nixpkgs.nixlore.dev>
References: <87343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87343#pullrequestreview-410305495
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
1 package failed to build:
octoprint

24 packages built:
doh-proxy google-music-scripts mitmproxy pantalaimon python27Packages.h2 python27Packages.marionette-harness python27Packages.marionette_driver python27Packages.mozprofile python27Packages.mozrunner python27Packages.wptserve python37Packages.aioh2 python37Packages.entrance python37Packages.entrance-with-router-features python37Packages.google-music python37Packages.h2 python37Packages.httpx python37Packages.matrix-nio python37Packages.sanic python37Packages.sanic-auth python37Packages.sentry-sdk python38Packages.aioh2 python38Packages.google-music python38Packages.h2 python38Packages.httpx
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
