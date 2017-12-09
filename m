From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GnuTLS fails to build for non-default nix store: Several packages fails to build because of mismatched sha256 hash
Date: Sat, 09 Dec 2017 09:16:11 +0000
Message-ID: <32052.c350435458@nixpkgs.nixlore.dev>
In-Reply-To: <32052@nixpkgs.nixlore.dev>
References: <32052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32052#issuecomment-350435458
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not encountered such issue (see our [CI](https://hydra.nixos.org/job/nixos/release-17.09/nixpkgs.gnutls.x86_64-linux/all)). Could you terminate and restart the build? Only gnutls will be rebuilt.
