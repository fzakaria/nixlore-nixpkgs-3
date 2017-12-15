From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camlistore: 0.9 -> perkeep 20170505
Date: Fri, 15 Dec 2017 14:55:04 +0000
Message-ID: <32697.c352025357@nixpkgs.nixlore.dev>
In-Reply-To: <32697@nixpkgs.nixlore.dev>
References: <32697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32697#issuecomment-352025357
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bummer that Go is broken on aarch64...

@grahamc It is not always broken: https://hydra.nixos.org/job/nixpkgs/trunk/go_1_8.aarch64-linux/all
I think the failures are mostly caused by haskell packages and may be mitigated by reducing jobs count (not build cores count) to 10 or fewer: https://github.com/NixOS/nixpkgs/pull/32271#issuecomment-351571748
