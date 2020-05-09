From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Sat, 09 May 2020 17:55:01 +0000
Message-ID: <75827.c626212955@nixpkgs.nixlore.dev>
In-Reply-To: <75827@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#issuecomment-626212955
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 75827` [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:
- python37Packages.pyro-ppl

- python38Packages.pyro-ppl

  4 packages failed to build:
- python37Packages.ignite

- python37Packages.pytorchWithCuda

- python38Packages.ignite

- python38Packages.pytorchWithCuda

  8 packages built:
- python37Packages.pytorch (python37Packages.pytorchWithoutCuda)

- python37Packages.pywick

- python37Packages.tensorly

- python37Packages.torchvision

- python38Packages.pytorch (python38Packages.pytorchWithoutCuda)

- python38Packages.pywick

- python38Packages.tensorly

- python38Packages.torchvision
