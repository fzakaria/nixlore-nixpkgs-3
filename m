From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pfstools: add netpbm support (fix #60841)
Date: Sat, 02 Nov 2019 18:16:01 +0000
Message-ID: <61083.r310782339@nixpkgs.nixlore.dev>
In-Reply-To: <61083@nixpkgs.nixlore.dev>
References: <61083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61083#pullrequestreview-310782339
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nix-review pr 61083` [1](https://github.com/Mic92/nix-review)

  1 package were build:
- pfstools

---
```console
$ ./results/pfstools/bin/pfsindcraw -h

Read an image in a camera RAW file format supported by
DCRAW and write pfs stream to the standard output as
if read from 16bit ppm file (no gamma correction,
white balance from camera if available).

Usage: pfsindcraw <file> [<file>...]

See the man page for more information.
```

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
