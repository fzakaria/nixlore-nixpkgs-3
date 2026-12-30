From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.11] glib: 2.90.1 -> 2.90.3
Date: Wed, 30 Dec 2026 13:19:09 +0000
Message-ID: <608282.r6560746652@nixpkgs.nixlore.dev>
In-Reply-To: <608282@nixpkgs.nixlore.dev>
References: <608282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608282#pullrequestreview-6560746652
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Change should be acceptable for the release
- After rebasing on the merge base between `release-26.11` and `staging-26.11` (98f27b1973ce7c64b52ef5279b443ac8ce8a93b1 at the time of writing):
  - Verified that `glib` builds on all 3 major platforms
  - Verified that `glib.tests` builds on all `x86_64-linux`
  - Verified that `gtk4` (revdep) builds on `x86_64-linux`
  - Verified basic functionality of all binary files of `glib` on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
