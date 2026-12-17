From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsecret: enable strictDeps, enable structuredAttrs, add pkgConfigModules/testMetaPkgConfig
Date: Thu, 17 Dec 2026 17:00:38 +0000
Message-ID: <603385.r6396052917@nixpkgs.nixlore.dev>
In-Reply-To: <603385@nixpkgs.nixlore.dev>
References: <603385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603385#pullrequestreview-6396052917
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- After rebasing on the merge base between `master` and `staging` (2910898284a214eb61f1ac6ed9b3784ee26434d1 at the time of writing):
  - Verified that `libsecret{,.tests}` build on `x86_64_linux` and `aarch64-linux`
  - Verified that `libsecret` builds on `aarch64-darwin`
  - Build output diffs of `libsecret{,.tests.libsecret-tpm2{,-abrmd}}` look harmless on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
