From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.6.1 -> 0.6.3
Date: Mon, 14 May 2018 02:58:49 +0000
Message-ID: <40469.c388683579@nixpkgs.nixlore.dev>
In-Reply-To: <40469@nixpkgs.nixlore.dev>
References: <40469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40469#issuecomment-388683579
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40469&attempt_id=0be56083-66a9-4e58-88b8-f73b132a1133)

Attempted: xonsh

Partial log (click to expand)
```

/nix/store/3qsgj8fy0wd8hsnqqir3zb63cwlpbp67-xonsh-0.6.3/lib/python3.6/site-packages/xonsh/platform.py:491: AttributeError
=============================== warnings summary ===============================
None
  [pytest] section in setup.cfg files is deprecated, use [tool:pytest] instead.

-- Docs: http://doc.pytest.org/en/latest/warnings.html
 17 failed, 2979 passed, 23 skipped, 4 deselected, 1 warnings in 66.63 seconds =
builder for '/nix/store/bxj41zy8vjxvd7wj0q7i8ilbw4r0s03j-xonsh-0.6.3.drv' failed with exit code 1
error: build of '/nix/store/bxj41zy8vjxvd7wj0q7i8ilbw4r0s03j-xonsh-0.6.3.drv' failed
```
