From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] check-meta: use system tuple in platforms
Date: Sun, 28 Apr 2019 04:20:51 +0000
Message-ID: <60349.c487342067@nixpkgs.nixlore.dev>
In-Reply-To: <60349@nixpkgs.nixlore.dev>
References: <60349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60349#issuecomment-487342067
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this!

Just a heads up, since checks failing don't send a notification:

```
attribute 'riscv' missing, at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/eval-2-shlevy.ewr1.nix.ci/pkgs/os-specific/linux/kexectools/default.nix:26:20
```
