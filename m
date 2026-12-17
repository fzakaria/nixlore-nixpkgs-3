From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: glibc.passthru.tests.withCheck on {aarch64,powerpc64}-linux
Date: Thu, 17 Dec 2026 23:14:53 +0000
Message-ID: <601978.c7824225009@nixpkgs.nixlore.dev>
In-Reply-To: <601978@nixpkgs.nixlore.dev>
References: <601978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/601978#issuecomment-7824225009
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scaling up the timeout abit made the tests pass 3/3 times on the weaker hardware. Everything submitted as #603914.
