From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edid-decode: init at git-2017-09-18
Date: Mon, 05 Feb 2018 13:23:05 +0000
Message-ID: <34599.c363082998@nixpkgs.nixlore.dev>
In-Reply-To: <34599@nixpkgs.nixlore.dev>
References: <34599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34599#issuecomment-363082998
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34599&attempt_id=aa9d439f-8e4e-4036-bf17-0e3b59440d65)

Partial log (click to expand)
```
                        printf("Made in year %hd\n", edid[0x11] + 1990);
                                             ~~~     ^~~~~~~~~~~~~~~~~
                                             %d
16 warnings generated.
installing
post-installation fixup
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2hnjdcz78lwxzsds36ixgxly5bfpvnmv-edid-decode-unstable/bin
patching script interpreter paths in /nix/store/2hnjdcz78lwxzsds36ixgxly5bfpvnmv-edid-decode-unstable
/nix/store/2hnjdcz78lwxzsds36ixgxly5bfpvnmv-edid-decode-unstable
```
