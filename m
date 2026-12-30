From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.11] gjs: 1.90.1 -> 1.90.2
Date: Wed, 30 Dec 2026 12:16:51 +0000
Message-ID: <608242.r6560037558@nixpkgs.nixlore.dev>
In-Reply-To: <608242@nixpkgs.nixlore.dev>
References: <608242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608242#pullrequestreview-6560037558
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Change should be acceptable for the release
- After rebasing on the merge base between `release-26.11` and `staging-26.11` (98f27b1973ce7c64b52ef5279b443ac8ce8a93b1 at the time of writing):
  - Verified that `gjs` builds on all 3 major platforms
  - Verified that `gjs.tests` builds on `x86_64-linux`
  - Verified basic functionality of the `gjs` binary on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
