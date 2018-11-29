From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.drmaa: init at 0.7.9
Date: Thu, 29 Nov 2018 20:54:43 +0000
Message-ID: <50900.c442989555@nixpkgs.nixlore.dev>
In-Reply-To: <50900@nixpkgs.nixlore.dev>
References: <50900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50900#issuecomment-442989555
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50900&attempt_id=9e2b5f4f-fe98-484e-8c22-0cc37fc53338)

Attempted: libcondordrmaa, snakemake

Partial log (click to expand)
```
  File "/private/tmp/nix-build-python3.7-docutils-0.14.drv-0/docutils-0.14/test3/test_command_line.py", line 19, in <module>
    locale_encoding = locale.getlocale()[1] or locale.getdefaultlocale()[1]
  File "/nix/store/yzdxaqyjpiygbaxb91nb723ghxa7f8fz-python3-3.7.1/lib/python3.7/locale.py", line 587, in getlocale
    return _parse_localename(localename)
  File "/nix/store/yzdxaqyjpiygbaxb91nb723ghxa7f8fz-python3-3.7.1/lib/python3.7/locale.py", line 495, in _parse_localename
    raise ValueError('unknown locale: %s' % localename)
ValueError: unknown locale: UTF-8
builder for '/nix/store/sq1wl4ifqydznd6579z2241cs32n430x-python3.7-docutils-0.14.drv' failed with exit code 1
cannot build derivation '/nix/store/jadmadlxl58ip1kxqd22xj0dwmkgcxnj-python3.7-snakemake-5.2.2.drv': 2 dependencies couldn't be built
error: build of '/nix/store/jadmadlxl58ip1kxqd22xj0dwmkgcxnj-python3.7-snakemake-5.2.2.drv' failed
```
