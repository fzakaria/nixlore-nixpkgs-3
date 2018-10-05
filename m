From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: Fix URL of CVE-2018-9918.patch
Date: Fri, 05 Oct 2018 14:00:27 +0000
Message-ID: <47899.c427375894@nixpkgs.nixlore.dev>
In-Reply-To: <47899@nixpkgs.nixlore.dev>
References: <47899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47899#issuecomment-427375894
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47899&attempt_id=21e8a218-e1a7-40c2-8f64-5db8c9817e9a)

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
builder for '/nix/store/4cdnak5j7wim4f0fn29acfniab366v27-qpdf-8.2.1.drv' failed with exit code 1
error: build of '/nix/store/4cdnak5j7wim4f0fn29acfniab366v27-qpdf-8.2.1.drv' failed
```
