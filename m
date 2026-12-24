From: "ryota2357" <ryota2357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-apple-macros: 1.4.1 -> 1.5.0
Date: Thu, 24 Dec 2026 09:07:16 +0000
Message-ID: <606792.c8027604930@nixpkgs.nixlore.dev>
In-Reply-To: <606792@nixpkgs.nixlore.dev>
References: <606792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606792#issuecomment-8027604930
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`nixpkgs-review-gha`](https://github.com/NixOS/nixpkgs/pull/606792#issuecomment-8023980253) reports that the `handy` build failed. This is not caused by this PR, and it also fails on the main branch because `microsoft-gsl`, which is a dependency of `handy`, failed to build.

note: `microsoft-gsl` is marked TODO in https://github.com/NixOS/nixpkgs/pull/562683#issuecomment-7425993736.
