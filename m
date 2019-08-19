From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: 0.10.1 -> 0.12.0
Date: Mon, 19 Aug 2019 23:24:57 +0000
Message-ID: <66947.c522791602@nixpkgs.nixlore.dev>
In-Reply-To: <66947@nixpkgs.nixlore.dev>
References: <66947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66947#issuecomment-522791602
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would first try HOME=$TMPDIR, if that doesnt work then, checkPhase = "cargo test --all --exclude=directory". I haven't done too much with rust packages, but there should be a way to selectively disable a subset of tests

There's `cargo test -- --skip some_test`
