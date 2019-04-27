From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kexec-tools: use depsBuildBuild to get the right compiler
Date: Sat, 27 Apr 2019 03:07:28 +0000
Message-ID: <60291.c487249692@nixpkgs.nixlore.dev>
In-Reply-To: <60291@nixpkgs.nixlore.dev>
References: <60291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60291#issuecomment-487249692
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you execute 32-bit binaries? Some hardening configs disable it IIRC.

Try running:

```
$ file /nix/store/cl92j2hbhyfs3l9cpr8lxycnpcrp17yp-bash-4.4-p23/bin/bash
$ /nix/store/cl92j2hbhyfs3l9cpr8lxycnpcrp17yp-bash-4.4-p23/bin/bash
```
