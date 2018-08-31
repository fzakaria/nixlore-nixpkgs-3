From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add installCheckTarget and installCheckFlags to manual
Date: Fri, 31 Aug 2018 18:57:23 +0000
Message-ID: <42464.c417759900@nixpkgs.nixlore.dev>
In-Reply-To: <42464@nixpkgs.nixlore.dev>
References: <42464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42464#issuecomment-417759900
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji Are you sure?

```
$ git rev-parse HEAD
477efb9d8752799c4de7b93289f3be35c3d7ea86

$ nix-instantiate nixos/release.nix -A tests.atd
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/kfllh170qnn5y2mzjqlqgz8xkxfiivr4-vm-test-run-atd.drv
/nix/store/w4k94m7cl2g8sn8yvy7vlnc4923dc1gb-vm-test-run-atd.drv
```
