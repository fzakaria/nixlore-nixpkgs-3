From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: 3.3.2 -> 3.3.3
Date: Thu, 01 Nov 2018 13:35:21 +0000
Message-ID: <49583.c435042666@nixpkgs.nixlore.dev>
In-Reply-To: <49583@nixpkgs.nixlore.dev>
References: <49583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49583#issuecomment-435042666
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49583&attempt_id=77de390e-7326-4d6d-b3f5-050f83d418c4)

Attempted: libarchive, fwup

The following builds were skipped because they don't evaluate on x86_64-darwin: ostree

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-fwup-1.2.5.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-fwup-1.2.5.drv-0/source'
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/sa4xy6faxg57y27cpdj9y75i4jqja4n4-fwup-1.2.5/bin
patching script interpreter paths in /nix/store/sa4xy6faxg57y27cpdj9y75i4jqja4n4-fwup-1.2.5
/nix/store/sa4xy6faxg57y27cpdj9y75i4jqja4n4-fwup-1.2.5/bin/img2fwup: interpreter directive changed from "/bin/bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/ki83cn3r6r8qb9b7rb6yvqm1xaka9q33-libarchive-3.3.3
/nix/store/sa4xy6faxg57y27cpdj9y75i4jqja4n4-fwup-1.2.5
```
