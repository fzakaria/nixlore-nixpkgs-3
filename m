From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kernel: enable module signing
Date: Wed, 11 Nov 2020 11:20:47 +0000
Message-ID: <87426.c725366571@nixpkgs.nixlore.dev>
In-Reply-To: <87426@nixpkgs.nixlore.dev>
References: <87426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87426#issuecomment-725366571
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can one sign modules after-the-fact with a key and make the kernel recognize it without rebuilding? While I understand signing modules after building would hurt binary reproducibility of derivations including kernel modules (will it? I've heard signatures can be stripped easily if needed or even accidentally) it would allow the private keys to be outside of `/nix/store`.
