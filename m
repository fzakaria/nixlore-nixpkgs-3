From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin stdenv: Make stdenv.cc, not stdenv itself, bring in libcxx
Date: Mon, 25 Dec 2017 11:57:29 +0000
Message-ID: <33042.r85482566@nixpkgs.nixlore.dev>
In-Reply-To: <33042@nixpkgs.nixlore.dev>
References: <33042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33042#pullrequestreview-85482566
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Great! I was thinking of making libcxx something first-class in the cc-wrapper, similar to libc. But this is already gets rid of most of the weirdness.

Reviewed-by: LnL7 <LnL7@users.noreply.github.com>
