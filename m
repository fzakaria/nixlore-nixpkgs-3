From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There should be an easy method to add extra kernel config in your configuration.nix file.
Date: Sat, 20 Apr 2019 03:28:35 +0000
Message-ID: <20187.c485054891@nixpkgs.nixlore.dev>
In-Reply-To: <20187@nixpkgs.nixlore.dev>
References: <20187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20187#issuecomment-485054891
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ops' opening:

> It seems that the kernels are built without taking into consideration system.requiredKernelConfig

is adressed by https://github.com/NixOS/nixpkgs/pull/55755 which is just a PoC. Hoping to get some feedback before cleaning up (now that the "koi" release is out, we may get more).
