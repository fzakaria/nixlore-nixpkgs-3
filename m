From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: Fix URL of CVE-2018-9918.patch
Date: Fri, 05 Oct 2018 13:59:32 +0000
Message-ID: <47899.c427375623@nixpkgs.nixlore.dev>
In-Reply-To: <47899@nixpkgs.nixlore.dev>
References: <47899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47899#issuecomment-427375623
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47899&attempt_id=29ed6eb6-dac0-4d28-90db-a2dcd19917c6)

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
builder for '/nix/store/g07hmn9k0wbm47bshvrmd1c0va1jyx11-qpdf-8.2.1.drv' failed with exit code 1
error: build of '/nix/store/g07hmn9k0wbm47bshvrmd1c0va1jyx11-qpdf-8.2.1.drv' failed
```
