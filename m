From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bootstrapping Nix to custom location fails
Date: Thu, 25 Jan 2018 13:05:33 +0000
Message-ID: <34236.c360461028@nixpkgs.nixlore.dev>
In-Reply-To: <34236@nixpkgs.nixlore.dev>
References: <34236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34236#issuecomment-360461028
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without using `install` script but instead manually wanting to install Nix to a profile:
```
# NIX_SSL_CERT_FILE=/nix/store/bqwyii1pzim4knds0qcf8xj2crzhr8in-nss-cacert-3.33/etc/ssl/certs/ca-bundle.crt  /nix/store/anj34ymdbkav30144z2s8c8sqn15smai-nix-1.12pre0_0000000/bin/nix-env -i /nix/store/anj34ymdbkav30144z2s8c8sqn15smai-nix-1.12pre0_0000000
installing 'nix-1.12pre0_0000000'
don't know how to build these paths:
  /nix/store/anj34ymdbkav30144z2s8c8sqn15smai-nix-1.12pre0_0000000
error: path '/nix/store/anj34ymdbkav30144z2s8c8sqn15smai-nix-1.12pre0_0000000' does not exist and cannot be created
```
