From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.matplotlib: remove propagated nose dep
Date: Fri, 27 Mar 2020 17:52:56 +0000
Message-ID: <83505.r383080554@nixpkgs.nixlore.dev>
In-Reply-To: <83505@nixpkgs.nixlore.dev>
References: <83505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83505#pullrequestreview-383080554
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

built the first 80 packages, failures are broke on master. Fairly certain this won't cause any regressions
```
[6/80/186 built (11 failed), 316 copied (2841.5/2842.8 MiB), 1235.2 MiB DL] building cq-editor-0.1RC1 (bui ...
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
