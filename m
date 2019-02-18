From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xapian: fix darwin build
Date: Mon, 18 Feb 2019 23:21:59 +0000
Message-ID: <55952.r204980232@nixpkgs.nixlore.dev>
In-Reply-To: <55952@nixpkgs.nixlore.dev>
References: <55952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55952#pullrequestreview-204980232
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the other tests also tries to perform network requests ([log](https://gist.github.com/LnL7/5d360396662eca0ad310e34289b69d58)).

```
/private/tmp/nix-build-xapian-1.4.10.drv-0/xapian-core-1.4.10/tests/.libs/apitest backend remotetcp_chert: All 290 tests passed, 5 skipped.
/private/tmp/nix-build-xapian-1.4.10.drv-0/xapian-core-1.4.10/tests/.libs/apitest total: 3257 tests passed, 1 failed, 46 skipped.
```
