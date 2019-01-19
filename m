From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: exa package is broken on nixos 18.09 channel
Date: Sat, 19 Jan 2019 14:11:30 +0000
Message-ID: <48489.c455783470@nixpkgs.nixlore.dev>
In-Reply-To: <48489@nixpkgs.nixlore.dev>
References: <48489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48489#issuecomment-455783470
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@petabyteboy Could you elaborate? I can't verify this on `nixos-18.09` as well as on `nixos-unstable`.

```shell
$ nix build nixpkgs.exa

$ exa -la result/bin/
.r-xr-xr-x 1.7M root  1 Jan  1970 exa
```
