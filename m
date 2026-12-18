From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-26.05] [Backport release-26.11] sympa: 6.2.76 -> 6.2.80
Date: Fri, 18 Dec 2026 09:38:08 +0000
Message-ID: <604120.r6408064309@nixpkgs.nixlore.dev>
In-Reply-To: <604120@nixpkgs.nixlore.dev>
References: <604120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604120#pullrequestreview-6408064309
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604120 --tests`
Commit: `5fe84ac4909c8727cdf44509e67259ee81fadf9d`

---
### `aarch64-linux`

  ✅ 1 test built:

- sympa.tests.sympa

  ✅ 6 packages built:

- perlPackages.ArchiveZipSimpleZip (perl5Packages.ArchiveZipSimpleZip)
- perlPackages.AuthCAS (perl5Packages.AuthCAS)
- perlPackages.CryptSMIME (perl5Packages.CryptSMIME)
- perlPackages.TaintUtil (perl5Packages.TaintUtil)
- perlPackages.TestTaint (perl5Packages.TestTaint)
- sympa

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
