From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pfstools: build pfsalign (fix #60843)
Date: Sat, 02 Nov 2019 18:00:26 +0000
Message-ID: <61050.r310781719@nixpkgs.nixlore.dev>
In-Reply-To: <61050@nixpkgs.nixlore.dev>
References: <61050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61050#pullrequestreview-310781719
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nix-review pr 61050` [1](https://github.com/Mic92/nix-review)

  1 package were build:
- pfstools

---
```console
$ ./results/pfstools/bin/pfsalign -h
pfsalign [-r index|--reference index] [-c (min|max)|--crop (min|max)] [-d|--display-matches] [-f|--fail-no-match] -v -h
See man page for more information.
```

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
