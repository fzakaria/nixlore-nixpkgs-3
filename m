From: "gnprice" <gnprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpython: Use optimizations, for a 25% speedup.
Date: Thu, 02 Apr 2020 07:34:11 +0000
Message-ID: <84072.c607673921@nixpkgs.nixlore.dev>
In-Reply-To: <84072@nixpkgs.nixlore.dev>
References: <84072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84072#issuecomment-607673921
X-GitHub-Login: gnprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Earlier PR #43442.

Ah, yeah -- I saw that one, and should have linked to it here. That PR was to turn on one of these flags, `--enable-optimizations`.

It looks like there weren't any benchmarks done in that thread; I think the benchmark results turn out to make a strong case that these optimizations are valuable.

The impact on build time was also much steeper in that version, because the upstream work to develop the new short profile task hadn't yet happened then.
