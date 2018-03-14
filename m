From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add NIX_LD_LIBRARY_PATH
Date: Wed, 14 Mar 2018 18:53:38 +0000
Message-ID: <31263.c373136007@nixpkgs.nixlore.dev>
In-Reply-To: <31263@nixpkgs.nixlore.dev>
References: <31263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31263#issuecomment-373136007
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij I think I worded my idea incorrectly -- I agree that those issues are not the same because of the same reasons you cited, my thought was that if we manage to solve #9415 using `libglvnd` or something close this solution would probably also fix current problems with Steam because we could then use #9415's solution to feed correct `libGL` and use `ld.so.cache` for everything else -- therefore no `{NIX_,}LD_LIBRARY_PATH` needed. I called them "same" in that regard.
