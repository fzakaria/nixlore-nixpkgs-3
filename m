From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbindgen: Disable tests rather than abusing RUSTC_BOOTSTRAP
Date: Wed, 24 Jul 2019 10:15:42 +0000
Message-ID: <65303.c514572282@nixpkgs.nixlore.dev>
In-Reply-To: <65303@nixpkgs.nixlore.dev>
References: <65303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65303#issuecomment-514572282
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just briefly read through this.

@SimonSapin Thank you for taking the time and looking into this! Very appreciated. I think FireFox was not the driving force behind having it in nixpkgs but one of the main consumers these days :-)

Is it possible to introduce (test) flags in cbindgen to disable tests that need nightly features? Maybe even detect if you are running on a nightly rustc version.

That way we could still run most of the tests and catch errors but would not need to resort to these kinds of hacks.
