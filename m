From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost167: Add lockfree next_prior patch
Date: Sat, 14 Jul 2018 21:23:08 +0000
Message-ID: <43313.c405050746@nixpkgs.nixlore.dev>
In-Reply-To: <43313@nixpkgs.nixlore.dev>
References: <43313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43313#issuecomment-405050746
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to get the patch from an external source rather than checking it in?

we can get it from https://github.com/boostorg/lockfree/commit/12726cda009a855073b9bedbdce57b6ce7763da2, but because the path is different from the distributed tarball, will also involved calling `patch` in postPatch, and boost/generic.nix to accept postPatch
