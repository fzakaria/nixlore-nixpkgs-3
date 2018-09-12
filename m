From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openssl: 1.1.0 -> 1.1.1
Date: Wed, 12 Sep 2018 20:12:28 +0000
Message-ID: <46524.c420781328@nixpkgs.nixlore.dev>
In-Reply-To: <46524@nixpkgs.nixlore.dev>
References: <46524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46524#issuecomment-420781328
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then the question is how following error can be possible ([from the x86_64-linux log](https://logs.nix.ci/?key=nixos/nixpkgs.46524&attempt_id=14b20dd2-f04d-4264-a071-759883c06ecb#16503)):

```
installing /nix/store/dvs7h6kgb3qrg9dxjvq93fzqbng5sjbd-nodejs-10.9.0/lib/node_modules/npm/node_modules/tweetnacl/CHANGELOG.md
installing /nix/store/dvs7h6kgb3qrg9dxjvq93fzqbng5sjbd-nodejs-10.9.0/lib/node_modules/npm/node_modules/tweetnacl/PULL_REQUEST_TEMPLATE.md
installing /nix/store/dvs7h6kgb3qrg9dxjvq93fzqbng5sjbd-nodejs-10.9.0/lib/node_modules/npm/node_modules/tweetnacl/AUTHORS.md
installing /nix/store/dvs7h6kgb3qrg9dxjvq93fzqbng5sjbd-nodejs-10.9.0/lib/node_modules/npm/node_modules/tweetnacl/README.md
installing /nix/store/dvs7h6kgb3qrg9dxjvq93fzqbng5s
builder for '/nix/store/dgilcdiprs124kwwm6vgxkb1ylwg70vm-nodejs-10.9.0.drv' failed with exit code 2
building '/nix/store/3z707vqg4k2biwlljdy070xpbdf21si0-powerline-rs-0.1.8.drv'...
unpacking sources
unpacking source archive /nix/store/bvklx0kpx3giaqcvbrb2r7i9mk6h4z6k-source
source root is source
```
