From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests: add some basic stdenv/cc-wrapper tests
Date: Tue, 05 Sep 2017 15:22:38 +0000
Message-ID: <28943.c327210364@nixpkgs.nixlore.dev>
In-Reply-To: <28943@nixpkgs.nixlore.dev>
References: <28943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28943#issuecomment-327210364
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't tried it yet, but looking it over I think it looks great, and is exactly what I was hoping for/suggesting in #28247.  Thank you for putting this together.

One thought: would it make sense to split compilation testing from executing the results? Not sure how that might work, my concern was regarding cross-compilers.

Short of a good answer to that, perhaps we can add an assert or something to indicate this is only intended for native compilers?

Anyway I'd rather see this merged without such consideration than stuck trying to accommodate them-- we really should have basic toolchain testing before marking things good for a channel update.
