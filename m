From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zenity: enable strictDeps, enable structuredAttrs
Date: Thu, 17 Dec 2026 17:43:11 +0000
Message-ID: <600323.r6396838601@nixpkgs.nixlore.dev>
In-Reply-To: <600323@nixpkgs.nixlore.dev>
References: <600323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600323#pullrequestreview-6396838601
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- After rebasing on the merge base between `master` and `staging` (2910898284a214eb61f1ac6ed9b3784ee26434d1 at the time of writing):
  - Verified that `zenity` builds on all 3 major platforms
  - Verified basic functionality of the `zenity` binary on `x86_64-linux`
  - Build output diff looks harmless on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
