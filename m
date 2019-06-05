From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: fix + add multinomials 1.3 + coqeal 1.0.0
Date: Wed, 05 Jun 2019 08:51:25 +0000
Message-ID: <62718.c498997130@nixpkgs.nixlore.dev>
In-Reply-To: <62718@nixpkgs.nixlore.dev>
References: <62718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62718#issuecomment-498997130
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Evaluation fails:

> error: while querying the derivation named 'coq8.8-mathcomp-1.7.0-analysis-0.1.0':
undefined variable 'mathcomp' at …/nixpkgs/pkgs/development/coq-modules/mathcomp/extra.nix:138:13

Also (unrelated to this PR, I guess, but worth mentioning), the naming is wrong: this `mathcomp-analysis` package is named “coq8.8-mathcomp” and has version “1.7.0-analysis-0.1.0”.
