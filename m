From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.html5-parser: 0.5.0 -> 0.5.1
Date: Thu, 31 Dec 2026 16:01:15 +0000
Message-ID: <607914.c8258956569@nixpkgs.nixlore.dev>
In-Reply-To: <607914@nixpkgs.nixlore.dev>
References: <607914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607914#issuecomment-8258956569
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607914`
Commit: `2a675a74f83f11ea6d57293380d360a6835b7474`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- calibre-no-speech

  ✅ 5 packages built:

- python314Packages.html5-parser
- python315Packages.html5-parser
- calibre
- unbook
- convertx

---

calibre-no-speech
<pre>  File &quot;/build/calibre-9.17.0/src/calibre/ebooks/oeb/polish/tests/container.py&quot;, line 241, in test_merge_file
    c = get_container(book)
  File &quot;/build/calibre-9.17.0/src/calibre/ebooks/oeb/polish/tests/container.py&quot;, line 22, in get_container
    return _gc(*args, **kwargs)
  File &quot;/build/calibre-9.17.0/src/calibre/ebooks/oeb/polish/container.py&quot;, line 1682, in get_container
    ebook = ebook_cls(path, log=log or default_log, tdir=tdir)
  File &quot;/build/calibre-9.17.0/src/calibre/ebooks/oeb/polish/container.py&quot;, line 1261, in __init__
    raise InvalidEpub(&#x27;OPF file does not exist at location pointed to by META-INF/container.xml&#x27;)
calibre.ebooks.oeb.polish.container.InvalidEpub: OPF file does not exist at location pointed to by META-INF/container.xml

Ran 818 tests in 16.0s
OK: 761  FAIL: 0  ERROR: 1  SKIP: 56

Slowest tests:
     4.7s  calibre.db.tests.writing.WritingTest.test_one_one
     4.5s  calibre.db.tests.writing.WritingTest.test_backup
     4.1s  calibre.utils.jxl_test.TestJXL.test_reading_damaged_jxl_images_is_safe
     3.8s  calibre.ebooks.oeb.polish.tests.kepubify.KepubifyTests.test_kepubify
     3.7s  calibre.db.tests.fts_api.FTSAPITest.test_fts_pool</pre>
