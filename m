From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Beets: fix keyfinder plugin (did not work) and add copyartifacts plugin
Date: Tue, 13 Sep 2016 06:11:33 +0000
Message-ID: <18476.c246584787@nixpkgs.nixlore.dev>
In-Reply-To: <18476@nixpkgs.nixlore.dev>
References: <18476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18476#issuecomment-246584787
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK we don't have a test framework for packages in nixpkgs. It seems the keyfinder plugin wasn't tested before either, so I see no reason in doubting that @michalrus are not correct. The diff also looks like it never worked before. That's why this should and can be merged.

Suggesting that @michalrus should add tests is not the right way to fix this. The beets package maintainers should.
