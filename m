From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GnuTLS fails to build for non-default nix store: Several packages fails to build because of mismatched sha256 hash
Date: Sun, 26 Nov 2017 11:53:06 +0000
Message-ID: <32052.c347003207@nixpkgs.nixlore.dev>
In-Reply-To: <32052@nixpkgs.nixlore.dev>
References: <32052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32052#issuecomment-347003207
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej @vcunat Hydra supports repeated builds for checking reproducibility. We could create a job that does repeated builds of `drv.src`.
