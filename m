From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubikey-manager: 0.4.0 -> 0.7.0
Date: Fri, 29 Jun 2018 23:01:35 +0000
Message-ID: <42728.c401494353@nixpkgs.nixlore.dev>
In-Reply-To: <42728@nixpkgs.nixlore.dev>
References: <42728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42728#issuecomment-401494353
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42728&attempt_id=ef28d4e6-15a2-4b45-bdc2-09715477fd68)

Attempted: python27Packages.fido2, python36Packages.fido2, yubikey-manager

Partial log (click to expand)
```
Successfully installed yubikey-manager-0.7.0
/private/tmp/nix-build-python2.7-yubikey-manager-0.7.0.drv-0/yubikey-manager-0.7.0
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ay67vqqb48snddn32h6mji1dzx06hn4c-python2.7-yubikey-manager-0.7.0/lib  /nix/store/ay67vqqb48snddn32h6mji1dzx06hn4c-python2.7-yubikey-manager-0.7.0/bin
patching script interpreter paths in /nix/store/ay67vqqb48snddn32h6mji1dzx06hn4c-python2.7-yubikey-manager-0.7.0
wrapping `/nix/store/ay67vqqb48snddn32h6mji1dzx06hn4c-python2.7-yubikey-manager-0.7.0/bin/ykman'...
/nix/store/1cr591cg474968a1xk4ky5mxjhc147ar-python2.7-fido2-0.3.0
/nix/store/wk4nbfpkdafi53lbr06ylvag3r5995am-python3.6-fido2-0.3.0
/nix/store/ay67vqqb48snddn32h6mji1dzx06hn4c-python2.7-yubikey-manager-0.7.0
```
