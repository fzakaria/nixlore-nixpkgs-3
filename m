From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poppler_utils: 0.66.0 -> 0.67.0
Date: Sat, 21 Jul 2018 20:46:11 +0000
Message-ID: <43915.c406822574@nixpkgs.nixlore.dev>
In-Reply-To: <43915@nixpkgs.nixlore.dev>
References: <43915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43915#issuecomment-406822574
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43915&attempt_id=c5af8c1d-9d20-40ca-9f1d-4e66d4c11c54)

Attempted: poppler_utils

Partial log (click to expand)
```
setting SOURCE_DATE_EPOCH to timestamp 1532035346 of file poppler-0.67.0/ChangeLog
patching sources
applying patch /nix/store/w3gv8xdylcglr9rkp3chcdm56hhq5vna-?id=267228bb071016621c80fc8514927905164aaeea
patching file utils/pdfsig.cc
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
2 out of 2 hunks ignored -- saving rejects to file utils/pdfsig.cc.rej
builder for '/nix/store/pw1hzzk14sq3w0qip5ssv6bs89z9jwx3-poppler-utils-0.67.0.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/pw1hzzk14sq3w0qip5ssv6bs89z9jwx3-poppler-utils-0.67.0.drv' failed
```
