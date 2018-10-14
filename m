From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.4.2 -> 1.5.1
Date: Sun, 14 Oct 2018 05:01:20 +0000
Message-ID: <48372.c429596894@nixpkgs.nixlore.dev>
In-Reply-To: <48372@nixpkgs.nixlore.dev>
References: <48372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48372#issuecomment-429596894
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48372&attempt_id=282c6186-a88d-49a1-b323-23bc115d9ef7)

Attempted: qutebrowser

Partial log (click to expand)
```
/nix/store/284xr3i6wcna4375k080269vrh0qp5ds-qutebrowser-1.5.1/share/qutebrowser/scripts/keytester.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/bndavpczvnb9mmmg8by731a3mgcz3w9g-python3-3.6.6/bin/python3"
/nix/store/284xr3i6wcna4375k080269vrh0qp5ds-qutebrowser-1.5.1/share/qutebrowser/scripts/importer.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/bndavpczvnb9mmmg8by731a3mgcz3w9g-python3-3.6.6/bin/python3"
/nix/store/284xr3i6wcna4375k080269vrh0qp5ds-qutebrowser-1.5.1/share/qutebrowser/scripts/hostblock_blame.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/bndavpczvnb9mmmg8by731a3mgcz3w9g-python3-3.6.6/bin/python3"
/nix/store/284xr3i6wcna4375k080269vrh0qp5ds-qutebrowser-1.5.1/share/qutebrowser/scripts/hist_importer.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/bndavpczvnb9mmmg8by731a3mgcz3w9g-python3-3.6.6/bin/python3"
/nix/store/284xr3i6wcna4375k080269vrh0qp5ds-qutebrowser-1.5.1/share/qutebrowser/scripts/dictcli.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/bndavpczvnb9mmmg8by731a3mgcz3w9g-python3-3.6.6/bin/python3"
/nix/store/284xr3i6wcna4375k080269vrh0qp5ds-qutebrowser-1.5.1/share/qutebrowser/scripts/open_url_in_instance.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/284xr3i6wcna4375k080269vrh0qp5ds-qutebrowser-1.5.1...
wrapping `/nix/store/284xr3i6wcna4375k080269vrh0qp5ds-qutebrowser-1.5.1/bin/.qutebrowser-wrapped'...
postPatchMkspecs
/nix/store/284xr3i6wcna4375k080269vrh0qp5ds-qutebrowser-1.5.1
```
