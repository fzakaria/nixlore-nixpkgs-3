From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: idris package missing gmp.h, can't compile hello world.
Date: Tue, 26 Mar 2019 01:35:09 +0000
Message-ID: <54579.c476439796@nixpkgs.nixlore.dev>
In-Reply-To: <54579@nixpkgs.nixlore.dev>
References: <54579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54579#issuecomment-476439796
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected to the commit that caused this: https://github.com/idris-lang/Idris-dev/pull/4472

This was in the idris update from 1.3.0 to 1.3.1

Currently looking into how this can be solved elegantly
