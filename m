From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/88] Get rid of 2 unneeded packages
Date: Thu, 05 Jul 2018 23:41:27 +0000
Message-ID: <43088.c402882616@nixpkgs.nixlore.dev>
In-Reply-To: <43088@nixpkgs.nixlore.dev>
References: <43088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43088#issuecomment-402882616
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43088&attempt_id=5b9ff0e2-0503-45c3-b00b-3bff36f2daab)

Attempted: lessc, xxd

Partial log (click to expand)
```
bcrypt-pbkdf@1.0.2 /nix/store/q9934lgw66qzkwq823fca98pb67d71m9-node-less-3.0.4/lib/node_modules/less/node_modules/bcrypt-pbkdf
tweetnacl@0.14.5 /nix/store/q9934lgw66qzkwq823fca98pb67d71m9-node-less-3.0.4/lib/node_modules/less/node_modules/tweetnacl
ecc-jsbn@0.1.1 /nix/store/q9934lgw66qzkwq823fca98pb67d71m9-node-less-3.0.4/lib/node_modules/less/node_modules/ecc-jsbn
jsbn@0.1.1 /nix/store/q9934lgw66qzkwq823fca98pb67d71m9-node-less-3.0.4/lib/node_modules/less/node_modules/jsbn
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q9934lgw66qzkwq823fca98pb67d71m9-node-less-3.0.4
patching script interpreter paths in /nix/store/q9934lgw66qzkwq823fca98pb67d71m9-node-less-3.0.4
checking for references to /build in /nix/store/q9934lgw66qzkwq823fca98pb67d71m9-node-less-3.0.4...
/nix/store/q9934lgw66qzkwq823fca98pb67d71m9-node-less-3.0.4
/nix/store/ikfmk7045gf5p056g2kx3ldrg1yjc93i-xxd-1003.1-2008
```
