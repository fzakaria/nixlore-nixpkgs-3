From: "CrystalGamma" <CrystalGamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] perl: build deterministically
Date: Thu, 16 Aug 2018 12:31:14 +0000
Message-ID: <45064.c413529321@nixpkgs.nixlore.dev>
In-Reply-To: <45064@nixpkgs.nixlore.dev>
References: <45064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45064#issuecomment-413529321
X-GitHub-Login: CrystalGamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've run the test suite, and it seems to produce one more failure than staging, which is weird since it seems to be a part of the language itself rather than anything interacting with the system (specifically it is t/op/each). I'll investigate it some more …
