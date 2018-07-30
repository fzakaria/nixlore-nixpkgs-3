From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcftools: 1.8 -> 1.9
Date: Mon, 30 Jul 2018 20:35:04 +0000
Message-ID: <43950.c409000941@nixpkgs.nixlore.dev>
In-Reply-To: <43950@nixpkgs.nixlore.dev>
References: <43950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43950#issuecomment-409000941
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43950&attempt_id=d5ada0e3-6647-403d-b94f-5527baba0ae5)

Attempted: python36Packages.pysam, python27Packages.pysam

Partial log (click to expand)
```
    samtools_version))

tests/samtools_test.py::PysamTest::testStatements
  /build/source/tests/samtools_test.py:139: UserWarning: versions of pysam.samtools and samtools differ: 1.6 != 1.8
    samtools_version))

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============== 804 passed, 9 skipped, 3 warnings in 82.07 seconds ==============
/nix/store/cvs05ix7p0qigk9pjjyknbj05w0bf989-python3.6-pysam-0.13.0
/nix/store/rblczmhhfkpvaf5l5g406hmsicpf6grf-python2.7-pysam-0.13.0
```
