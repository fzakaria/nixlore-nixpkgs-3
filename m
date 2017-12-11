From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC/RDY] neomutt: 2017-12-08 -> 2017-12-15
Date: Mon, 11 Dec 2017 15:56:35 +0000
Message-ID: <32546.c350766732@nixpkgs.nixlore.dev>
In-Reply-To: <32546@nixpkgs.nixlore.dev>
References: <32546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32546#issuecomment-350766732
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir I cannot reproduce your error. I did `nix-build -A neomutt --check ~/src/nixpkgs > .neomutt-idn-testbuild.log 2>&1` and the only thing containing `error` is:

`error: derivation ‘/nix/store/2slc85kf64dc3qds3lfa61ch7msfnr2n-neomutt-20171208.drv’ may not be deterministic: output ‘/nix/store/519cp7axvh8s6d8bxwbif7ki09a422kb-neomutt-20171208’ differs`
