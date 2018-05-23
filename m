From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvm, top-level: Baby steps towards cross support
Date: Wed, 23 May 2018 05:41:02 +0000
Message-ID: <40961.c391226858@nixpkgs.nixlore.dev>
In-Reply-To: <40961@nixpkgs.nixlore.dev>
References: <40961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40961#issuecomment-391226858
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40961&attempt_id=ab2f5eea-29a2-47a1-aa70-ba7ed0a04ce3)

Attempted: llvm

Partial log (click to expand)
```
these paths will be fetched (37.22 MiB download, 234.41 MiB unpacked):
  /nix/store/87k8q7x4j1mzgq4r69lkvsyhvk47xrcr-llvm-5.0.1-lib
  /nix/store/khmzmxzyxik5v4vkg8n0l8p6kfcx3x95-llvm-5.0.1
copying path '/nix/store/87k8q7x4j1mzgq4r69lkvsyhvk47xrcr-llvm-5.0.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/khmzmxzyxik5v4vkg8n0l8p6kfcx3x95-llvm-5.0.1' from 'https://cache.nixos.org'...
/nix/store/khmzmxzyxik5v4vkg8n0l8p6kfcx3x95-llvm-5.0.1
```
