From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broken package: salt
Date: Thu, 22 Dec 2016 04:10:06 +0000
Message-ID: <20458.c268714143@nixpkgs.nixlore.dev>
In-Reply-To: <20458@nixpkgs.nixlore.dev>
References: <20458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20458#issuecomment-268714143
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about the delay. I just grabbed `/nix/store/an07nmq3kjaj3vf4347y808yffjdrprd-salt-2016.3.3` (for Linux x86-64) from a recent build on Hydra (https://hydra.nixos.org/build/45007398), which seems to work:

```
$ nix-store -r /nix/store/an07nmq3kjaj3vf4347y808yffjdrprd-salt-2016.3.3
$ cd /nix/store/an07nmq3kjaj3vf4347y808yffjdrprd-salt-2016.3.3
$ ./bin/salt --version
salt 2016.3.3 (Boron)
```
