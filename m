From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gssdp_1_6: enable strictDeps, structuredAttrs, modernize
Date: Thu, 17 Dec 2026 13:26:06 +0000
Message-ID: <602504.r6392128149@nixpkgs.nixlore.dev>
In-Reply-To: <602504@nixpkgs.nixlore.dev>
References: <602504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602504#pullrequestreview-6392128149
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- After rebasing on the merge base between `master` and `staging` (2910898284a214eb61f1ac6ed9b3784ee26434d1 at the time of writing):
  - Verified that `gssdp_1_6{,.tests}` build on all 3 major platforms
  - No CA hash change on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
