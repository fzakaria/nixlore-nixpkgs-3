From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gjs: enable structuredAttrs, modernize, patch test shebangs
Date: Tue, 29 Dec 2026 23:46:26 +0000
Message-ID: <606341.r6553075432@nixpkgs.nixlore.dev>
In-Reply-To: <606341@nixpkgs.nixlore.dev>
References: <606341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606341#pullrequestreview-6553075432
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- After rebasing on the merge base between `master` and `staging` (6fd3345e7e96487542b5d364adb7ddb331feb2da at the time of writing):
  - Verified that `gjs` builds on all 3 major platforms
  - Verified that `gjs.tests` build on `x86_64-linux` and `aarch64-linux`
  - Verified basic functionality of the `gjs` binary on `x86_64-linux`
  - Build output diff looks reasonable on `x86_64-linux`

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
