From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtmanager: 2.1.0 -> 2.2.0
Date: Wed, 03 Jul 2019 03:50:08 +0000
Message-ID: <64226.r257248420@nixpkgs.nixlore.dev>
In-Reply-To: <64226@nixpkgs.nixlore.dev>
References: <64226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64226#pullrequestreview-257248420
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`$ nix-review pr 64226` passes
diff LGTM
binary works (only tested virt-manager)

```
[5 built, 88 copied (596.6 MiB), 127.1 MiB DL]
https://github.com/NixOS/nixpkgs/pull/64226
1 package were build:
virtmanager
```
```
[nix-shell:~/.cache/nix-review/pr-64226]$ ./results/virtmanager/bin/virt-manager --help
usage: virt-manager [options]
...
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
