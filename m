From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] midisheetmusic: put timidity in PATH also
Date: Wed, 16 Jan 2019 17:24:16 +0000
Message-ID: <53813.c454865438@nixpkgs.nixlore.dev>
In-Reply-To: <53813@nixpkgs.nixlore.dev>
References: <53813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53813#issuecomment-454865438
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I don't truly understand what happens here. Sometimes if I run software it says it can't find timidity, however if I do `nix-build --check`, it says
`error: derivation '/nix/store/kja102pfzxg8gq74zfbxbjpbw32fv6lm-midisheetmusic-2.6.drv' may not be deterministic: output '/nix/store/lj56zh0g55gywvjnxh114js3hbk45qgl-midisheetmusic-2.6' differs`
and resulted software is able to find timidity O_o
