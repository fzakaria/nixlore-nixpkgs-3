From: "bobberb" <bobberb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neverest: 1.0.0-beta -> 1.0.0
Date: Mon, 21 Dec 2026 03:22:44 +0000
Message-ID: <593866.r6434447472@nixpkgs.nixlore.dev>
In-Reply-To: <593866@nixpkgs.nixlore.dev>
References: <593866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593866#pullrequestreview-6434447472
X-GitHub-Login: bobberb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please update the 27.05 release note to tell beta users to sync with the beta until nothing is queued, then move the old store aside before running `neverest sync --init`. The [upstream release notes](https://github.com/pimalaya/neverest/releases/tag/v1.0.0) say 1.0.0 refuses beta stores rather than migrating them, so starting fresh can leave pending writes behind. Please also rebase to resolve the merge conflict. The packaging changes otherwise look good on static review.
