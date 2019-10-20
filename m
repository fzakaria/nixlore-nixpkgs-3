From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] facter: 3.13.2 -> 3.14.5
Date: Sun, 20 Oct 2019 16:47:18 +0000
Message-ID: <64019.r304267272@nixpkgs.nixlore.dev>
In-Reply-To: <64019@nixpkgs.nixlore.dev>
References: <64019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64019#pullrequestreview-304267272
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nix-review pr 64019` [1](https://github.com/Mic92/nix-review)

  1 package were build:
- facter

---
```console
$ ./results/facter/bin/facter --version
3.14.5

$ ./results/facter/bin/facter processors.count
4
```

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
