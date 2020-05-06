From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phoronix-test-suite: 9.4.1 -> 9.6.0
Date: Wed, 06 May 2020 12:50:52 +0000
Message-ID: <87080.r406578862@nixpkgs.nixlore.dev>
In-Reply-To: <87080@nixpkgs.nixlore.dev>
References: <87080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87080#pullrequestreview-406578862
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

change looks sane

`passthru.tests` was run by @r-ryantm and i also ran them locally. they work as intended

also tested a benchmark locally:

`/nix/store/sx9kyxbam6fbhsk82f69rxkmgx47hcaq-phoronix-test-suite-9.6.0/bin/phoronix-test-suite run pts/t-test1`

Reviewed-by: davidak <davidak@users.noreply.github.com>
