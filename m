From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: disable tests
Date: Tue, 27 Aug 2019 11:14:04 +0000
Message-ID: <65612.c525255481@nixpkgs.nixlore.dev>
In-Reply-To: <65612@nixpkgs.nixlore.dev>
References: <65612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65612#issuecomment-525255481
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am seeing

```
PASS: testdb 1 /db/open
PASS: testdb 2 /db/serialize
PASS: testdb 3 /db/modify
SKIP: test-doc-portal 1 /db/version # SKIP this test requires FUSE
SKIP: test-doc-portal 2 /db/create_doc # SKIP this test requires FUSE
SKIP: test-doc-portal 3 /db/recursive_doc # SKIP this test requires FUSE
SKIP: test-doc-portal 4 /db/create_docs # SKIP this test requires FUSE
SKIP: test-doc-portal 5 /db/add_named # SKIP this test requires FUSE
PASS: test-permission-store 1 /permissions/version
PASS: test-permission-store 2 /permissions/change
PASS: test-permission-store 3 /permissions/lookup
PASS: test-permission-store 4 /permissions/create
============================================================================
Testsuite summary for xdg-desktop-portal 1.4.2
============================================================================
# TOTAL: 12
# PASS:  7
# SKIP:  5
# XFAIL: 0
# FAIL:  0
# XPASS: 0
# ERROR: 0

```
