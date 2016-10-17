From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make `overridePackages` extend rather than replace existing overrides
Date: Mon, 17 Oct 2016 20:41:24 +0000
Message-ID: <19496.c254327360@nixpkgs.nixlore.dev>
In-Reply-To: <19496@nixpkgs.nixlore.dev>
References: <19496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19496#issuecomment-254327360
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Ah, I didn't catch the distinction between `overridePackages` and `packageOverrides` -- kept reading them as if they were one in the same. In fact, I didn't know about `overridePackages`, which was apparently introduced here: https://github.com/nixos/nixpkgs/commit/7f5f9072ad.

In that case, I think this is probably fine as is. I'll put it through its paces tonight and merge.
