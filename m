From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sympy updates
Date: Wed, 05 Nov 2014 13:29:02 +0000
Message-ID: <4835.c61806438@nixpkgs.nixlore.dev>
In-Reply-To: <4835@nixpkgs.nixlore.dev>
References: <4835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4835#issuecomment-61806438
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric I don't know what to disable. There was no obvious reason why the
test suite failed; it appeared to run to completion without exceeding the expected
failure rate.
The test suite takes forever to complete on my machine, limiting my ability to
experiment.
Seeing as correctness is kind of important for numerics, I suppose its best to omit the
patch that disables the tests until the underlying cause is identified.
