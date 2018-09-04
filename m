From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Tue, 04 Sep 2018 06:08:36 +0000
Message-ID: <45717.c418251531@nixpkgs.nixlore.dev>
In-Reply-To: <45717@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#issuecomment-418251531
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the past, I have experiences the anti-pattern where on two different contributions, I was told to go from A to B, then on the second, from B to A. (Don't remember if this was code style, or API use.)

Yes I can see how that can happen for certain style/convention discussions (I think I have seen the exact thing happen when discussing whether `version = "1.2.3";` belongs in a `let` block or the derivation itself). But I don't buy it for this case of `stdenv.fooPlatform` vs` fooPlatform` since a one or two `git grep`s immediately gives away the answer to which is the more conventional one.
