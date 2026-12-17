From: "damhiya" <damhiya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocqPackages.MenhirLib: enable for Rocq 9.3
Date: Thu, 17 Dec 2026 16:06:07 +0000
Message-ID: <602005.c7812055819@nixpkgs.nixlore.dev>
In-Reply-To: <602005@nixpkgs.nixlore.dev>
References: <602005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602005#issuecomment-7812055819
X-GitHub-Login: damhiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a correct fix, but the patch is not yet released by the upstream. Rocq opam archive explicitly marked coq-menhirlib 20260203 as incompatible with rocq 9.3: https://github.com/rocq-prover/opam/commit/65cb9314fdd9a83db1f0f7a872caeb1cc1723377.

Is there a consensus on applying unreleased patch to rocq libraries? If not, I'm weakly against merging this.
