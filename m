From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for 17.09
Date: Sun, 24 Sep 2017 01:32:00 +0000
Message-ID: <28643.c331680461@nixpkgs.nixlore.dev>
In-Reply-To: <28643@nixpkgs.nixlore.dev>
References: <28643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28643#issuecomment-331680461
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested my changes to the radicale tests in #29521 locally when I made the PR and just again now with a fresh master, and `nix-build nixos/tests/radicale.nix` is succeeding for me. Would appreciate some help figuring out why it's failing on Hydra (cc @Infinisil and @pSub as co-maintainers).

I've been testing on Arch Linux with Nix 1.11.15, sandboxing enabled,
