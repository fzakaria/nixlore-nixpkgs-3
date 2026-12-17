From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libadwaita: enable strictDeps, structuredAttrs, modernize
Date: Thu, 17 Dec 2026 13:49:09 +0000
Message-ID: <602555.r6392555816@nixpkgs.nixlore.dev>
In-Reply-To: <602555@nixpkgs.nixlore.dev>
References: <602555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602555#pullrequestreview-6392555816
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- After rebasing on the merge base between `master` and `staging` (2910898284a214eb61f1ac6ed9b3784ee26434d1 at the time of writing):
  - Verified that `libadwaita{,.tests}` build on all 3 major platforms
  - Build output diff looks harmless on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
