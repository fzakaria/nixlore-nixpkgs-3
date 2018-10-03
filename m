From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkl: init at 2019.0.117
Date: Wed, 03 Oct 2018 12:12:06 +0000
Message-ID: <47182.c426614137@nixpkgs.nixlore.dev>
In-Reply-To: <47182@nixpkgs.nixlore.dev>
References: <47182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47182#issuecomment-426614137
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there some documentation I can read up on them?

There is https://nixos.org/nix/manual/#fixed-output-drvs

> It looks to me like that fetchzip package still depends on stdenv and would be rebuilt on a change?

Derivations that specify `outputHash` are not rebuilt when their dependencies change.
