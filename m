From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysam: init at 0.13
Date: Mon, 05 Feb 2018 23:48:24 +0000
Message-ID: <34532.c363260677@nixpkgs.nixlore.dev>
In-Reply-To: <34532@nixpkgs.nixlore.dev>
References: <34532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34532#issuecomment-363260677
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34532&attempt_id=none)

Partial log (click to expand)
```

=============================== warnings summary ===============================
tests/AlignmentFile_test.py::TestTruncatedBAM::testTruncatedBam2
  /tmp/nix-build-python3.6-pysam-0.13.0.drv-0/source/tests/AlignmentFile_test.py:1757: UserWarning: no BGZF EOF marker; file may be truncated
    ignore_truncation=True)

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============== 804 passed, 9 skipped, 1 warnings in 76.89 seconds ==============
/nix/store/lkxpg85asvwq7fv9zd0a4hjmf7v0j5li-python2.7-pysam-0.13.0
/nix/store/grwy2hln9rbaz52vy05y0639yzxs8r5s-python3.6-pysam-0.13.0
```
