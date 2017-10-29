From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZODB: fix broken tests in 5.3.0
Date: Sun, 29 Oct 2017 11:47:26 +0000
Message-ID: <30925.r72695023@nixpkgs.nixlore.dev>
In-Reply-To: <30925@nixpkgs.nixlore.dev>
References: <30925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30925#pullrequestreview-72695023
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
Doctest: ZODB.FileStorage.tests.pack_keep_old ... ok
pack_with_repeated_blob_records (ZODB.FileStorage.tests)
Doctest: ZODB.FileStorage.tests.pack_with_repeated_blob_records ... ok

----------------------------------------------------------------------
Ran 1163 tests in 160.377s

OK
/nix/store/9d9xnhbp417pw5yyvaip9q42d9c91nf9-python2.7-ZODB-5.3.0
/nix/store/i00a4na43ahab7spz4ji0zpfg2h66c0r-python3.6-ZODB-5.3.0
```

Reviewed-by: GrahamcOfBorg <GrahamcOfBorg@users.noreply.github.com>
