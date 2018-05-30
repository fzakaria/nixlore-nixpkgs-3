From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshift: fix mkdir command
Date: Wed, 30 May 2018 23:34:16 +0000
Message-ID: <41274.c393352660@nixpkgs.nixlore.dev>
In-Reply-To: <41274@nixpkgs.nixlore.dev>
References: <41274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41274#issuecomment-393352660
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41274&attempt_id=201847d5-c199-4682-a26c-6cdbc0ce2ee1)

Attempted: openshift

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n9419nyamml18vnqsc8qy90n9k95ip2g-openshift-origin-3.9.0
shrinking /nix/store/n9419nyamml18vnqsc8qy90n9k95ip2g-openshift-origin-3.9.0/bin/oc
shrinking /nix/store/n9419nyamml18vnqsc8qy90n9k95ip2g-openshift-origin-3.9.0/bin/openshift
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n9419nyamml18vnqsc8qy90n9k95ip2g-openshift-origin-3.9.0/bin
patching script interpreter paths in /nix/store/n9419nyamml18vnqsc8qy90n9k95ip2g-openshift-origin-3.9.0
checking for references to /build in /nix/store/n9419nyamml18vnqsc8qy90n9k95ip2g-openshift-origin-3.9.0...
/nix/store/n9419nyamml18vnqsc8qy90n9k95ip2g-openshift-origin-3.9.0
```
