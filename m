From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: Fix URL of CVE-2018-9918.patch
Date: Fri, 05 Oct 2018 13:59:36 +0000
Message-ID: <47899.c427375649@nixpkgs.nixlore.dev>
In-Reply-To: <47899@nixpkgs.nixlore.dev>
References: <47899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47899#issuecomment-427375649
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47899&attempt_id=9249bceb-18cd-495e-ac23-b0c5491f487a)

Attempted: qpdf

Partial log (click to expand)
```
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file qpdf/qtest/qpdf/issue-146.out.rej
The next patch would create the file qpdf/qtest/qpdf/issue-202.out,
which already exists!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored
builder for '/nix/store/4v7lfisry1s6f9362cmhzipg3dnmbzfk-qpdf-8.2.1.drv' failed with exit code 1
error: build of '/nix/store/4v7lfisry1s6f9362cmhzipg3dnmbzfk-qpdf-8.2.1.drv' failed
```
