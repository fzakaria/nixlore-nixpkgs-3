From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwrapped GCC is propagated to user environments
Date: Wed, 22 Dec 2021 11:24:01 +0000
Message-ID: <21751.c999499262@nixpkgs.nixlore.dev>
In-Reply-To: <21751@nixpkgs.nixlore.dev>
References: <21751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21751#issuecomment-999499262
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We force the prefix to be the same as what nix thinks `targetPrefix` should be in general. So I guess we need to figure out why `CC_FOR_BUILD` would get a prefix for a native build?
