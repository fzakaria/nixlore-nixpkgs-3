From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.cgi: 4.59 -> 5.02
Date: Mon, 14 Dec 2026 06:13:33 +0000
Message-ID: <588958.r6325525768@nixpkgs.nixlore.dev>
In-Reply-To: <588958@nixpkgs.nixlore.dev>
References: <588958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588958#pullrequestreview-6325525768
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Rebuild a few of the downstream consumers, seems fine.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --package perlPackages.CGIFast --package perlPackages.TestWWWMechanizeCGI --package perlPackages.WWWMechanize --package perlPackages.TemplateToolkit --package perlPackages.CGIEmulatePSGI --package perlPackages.HTMLMason --package perlPackages.CGICompile --package git --package perlPackages.CGI`
Commit: `b70bf9dae87d06c16f151c2d25007394257cd0f6`

---
### `aarch64-linux`

  ✅ 9 packages built:

- git
- perlPackages.CGI
- perlPackages.CGICompile
- perlPackages.CGIEmulatePSGI
- perlPackages.CGIFast
- perlPackages.HTMLMason
- perlPackages.TemplateToolkit
- perlPackages.TestWWWMechanizeCGI
- perlPackages.WWWMechanize

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
