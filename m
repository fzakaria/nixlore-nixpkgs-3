From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgudev: enable structuredAttrs, modernize
Date: Thu, 17 Dec 2026 17:30:41 +0000
Message-ID: <600307.r6396606116@nixpkgs.nixlore.dev>
In-Reply-To: <600307@nixpkgs.nixlore.dev>
References: <600307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600307#pullrequestreview-6396606116
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- After rebasing on the merge base between `master` and `staging` (2910898284a214eb61f1ac6ed9b3784ee26434d1 at the time of writing):
  - Verified that `libgudev{,.tests}` build on `x86_64-linux` and `aarch64-linux`
  - No CA hash change on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
