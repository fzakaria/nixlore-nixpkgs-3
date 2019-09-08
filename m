From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: add support for renaming crates
Date: Sun, 08 Sep 2019 10:55:21 +0000
Message-ID: <68296.r285208916@nixpkgs.nixlore.dev>
In-Reply-To: <68296@nixpkgs.nixlore.dev>
References: <68296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68296#pullrequestreview-285208916
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The changes per se look good to me! It's in line with what I was also mentioning on the crates2nix repo. Thank you so much for taking the time and initiative to fix it :)

I agree with @andir that there should be some tests with this change. Maybe you can just use the same minimal example that I put in https://github.com/gilligan/rs-nix-test to verify that things are working.

With tests added i'd be happy to see this merged. Oh, and I think we should also get this into 18.09, right?
