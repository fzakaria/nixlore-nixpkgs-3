From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwrapped GCC is propagated to user environments
Date: Sun, 19 Dec 2021 21:40:20 +0000
Message-ID: <21751.c997465914@nixpkgs.nixlore.dev>
In-Reply-To: <21751@nixpkgs.nixlore.dev>
References: <21751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21751#issuecomment-997465914
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All this makes me wish more I had time to fix https://github.com/NixOS/nixpkgs/pull/132343. We can then simplify cc-wrapper, which will generally help restore sanity. We might also be able to use the resulting freed up "complexity budget" to make a `ccWithPacages` like `ghcWithPackages` which would be good for various ad-hoc compilation outside nix derivations.
