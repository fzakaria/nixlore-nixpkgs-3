From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] json-glib: fix CVE-2026-120194
Date: Wed, 16 Dec 2026 16:32:52 +0000
Message-ID: <601359.r6375641480@nixpkgs.nixlore.dev>
In-Reply-To: <601359@nixpkgs.nixlore.dev>
References: <601359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601359#pullrequestreview-6375641480
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216163252.LRewrPleHY16n_jWsA9TwuObQgzCv7v68u8pAtvOpbs@z>

Approved.

- Change should be acceptable for the release
- After rebasing on the merge base between `release-26.05` and `staging-26.05` (1051872b4cda28b0bc81284b1811076b37ef45e0 at the time of writing), built on platform:
  - `x86_64-linux` — `json-glib`, `json-glib.tests`, `ibus`
  - `aarch64-linux` — `json-glib`, `json-glib.tests`, `ibus`
  - `aarch64-darwin` — `json-glib`

Security tracker issue: https://github.com/NixOS/nixpkgs/issues/581718

Reviewed-by: thunze <thunze@users.noreply.github.com>
