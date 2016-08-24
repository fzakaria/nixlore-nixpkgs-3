From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plotutils: disable i686 tests
Date: Wed, 24 Aug 2016 20:21:04 +0000
Message-ID: <17910.c242195079@nixpkgs.nixlore.dev>
In-Reply-To: <17910@nixpkgs.nixlore.dev>
References: <17910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17910#issuecomment-242195079
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a commit on staging/hardened-stdenv that just disabled the broken test. I've cherry-picked to master to help with resolving the conflict for whoever merges staging to master first in 075e33a682621b1655fef9217a18a6f1e2234230.
