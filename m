From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: enable strictDeps, enable structuredAttrs, modernize
Date: Thu, 17 Dec 2026 10:52:48 +0000
Message-ID: <603008.r6389736590@nixpkgs.nixlore.dev>
In-Reply-To: <603008@nixpkgs.nixlore.dev>
References: <603008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603008#pullrequestreview-6389736590
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- After rebasing on the merge base between `master` and `staging` (2910898284a214eb61f1ac6ed9b3784ee26434d1 at the time of writing):
  - Verified that the package builds on all 3 major platforms
  - Build output diff looks harmless on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
