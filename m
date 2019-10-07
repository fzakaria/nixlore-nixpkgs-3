From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Experience trying to update nodePackages
Date: Mon, 07 Oct 2019 13:00:29 +0000
Message-ID: <70621.c538998669@nixpkgs.nixlore.dev>
In-Reply-To: <70621@nixpkgs.nixlore.dev>
References: <70621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70621#issuecomment-538998669
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally managed to generate the set ! 

I have the following error when trying to install "insect". I will try to fix it, posting just in case anyone had an idea 
```
xdg-basedir@2.0.0 /nix/store/2nx32z7yz18238z1aaq4zbrbnfywsvd7-node_insect-5.3.0/lib/node_modules/insect/node_modules/xdg-basedir
os-homedir@1.0.2 /nix/store/2nx32z7yz18238z1aaq4zbrbnfywsvd7-node_insect-5.3.0/lib/node_modules/insect/node_modules/os-homedir
   ...........] / postinstall: sill install executeActionsor for puK
> insect@5.3.0 postinstall /nix/store/2nx32z7yz18238z1aaq4zbrbnfywsvd7-node_insect-5.3.0/lib/node_modules/insect
> bower --allow-root install && npm run browserify && npm run copy

sh: bower: command not found
npm ERR! file sh
npm ERR! code ELIFECYCLE
npm ERR! errno ENOENT
npm ERR! syscall spawn
npm ERR! insect@5.3.0 postinstall: `bower --allow-root install && npm run browserify && npm run copy`
npm ERR! spawn ENOENT
npm ERR!
npm ERR! Failed at the insect@5.3.0 postinstall script.
npm ERR! This is probably not a problem with npm. There is likely additional logging output above.

npm ERR! A complete log of this run can be found in:
npm ERR!     /build/.npm/_logs/2019-10-07T12_56_52_498Z-debug.log

note: keeping build directory '/tmp/nix-build-node_insect-5.3.0.drv-0'
builder for '/nix/store/17rdl9rsb4i8lwhg85pzh0m12rncsyfj-node_insect-5.3.0.drv' failed with exit code 1
error: build of '/nix/store/17rdl9rsb4i8lwhg85pzh0m12rncsyfj-node_insect-5.3.0.drv' failed
```
