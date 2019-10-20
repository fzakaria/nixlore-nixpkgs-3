From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: build from Git tag (instead of dist tarball)
Date: Sun, 20 Oct 2019 16:10:48 +0000
Message-ID: <71375.c544266524@nixpkgs.nixlore.dev>
In-Reply-To: <71375@nixpkgs.nixlore.dev>
References: <71375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71375#issuecomment-544266524
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`jq` fails to build for me on macos 10.13:

```
FAIL: tests/optionaltest
FAIL: tests/mantest
FAIL: tests/jqtest
FAIL: tests/onigtest
FAIL: tests/shtest
PASS: tests/utf8test
FAIL: tests/base64test
============================================================================
Testsuite summary for jq 1.6
============================================================================
# TOTAL: 7
# PASS:  1
# SKIP:  0
# XFAIL: 0
# FAIL:  6
# XPASS: 0
# ERROR: 0
============================================================================
```
