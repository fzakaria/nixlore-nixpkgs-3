From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cadence: fix wrong wrappings
Date: Sun, 25 Nov 2018 18:36:52 +0000
Message-ID: <50610.c441462081@nixpkgs.nixlore.dev>
In-Reply-To: <50610@nixpkgs.nixlore.dev>
References: <50610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50610#issuecomment-441462081
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50610&attempt_id=fbe0d813-8647-4f8e-99c1-5370df2d97e7)

Attempted: cadence

Partial log (click to expand)
```
/nix/store/00abkzag1iqr6fiwbad4x2qm7il3gxb1-cadence/share/cadence/src/catia.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/y78kh4c49qz3m8al5mmxqxanncfs4x0h-python3-3.7.1/bin/python3"
/nix/store/00abkzag1iqr6fiwbad4x2qm7il3gxb1-cadence/share/cadence/src/shared.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/y78kh4c49qz3m8al5mmxqxanncfs4x0h-python3-3.7.1/bin/python3"
/nix/store/00abkzag1iqr6fiwbad4x2qm7il3gxb1-cadence/share/cadence/src/claudia_launcher.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/y78kh4c49qz3m8al5mmxqxanncfs4x0h-python3-3.7.1/bin/python3"
/nix/store/00abkzag1iqr6fiwbad4x2qm7il3gxb1-cadence/share/cadence/src/patchcanvas.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/y78kh4c49qz3m8al5mmxqxanncfs4x0h-python3-3.7.1/bin/python3"
/nix/store/00abkzag1iqr6fiwbad4x2qm7il3gxb1-cadence/bin/cadence-pulse2loopback: interpreter directive changed from "/bin/bash" to "/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/bash"
/nix/store/00abkzag1iqr6fiwbad4x2qm7il3gxb1-cadence/bin/cadence-pulse2jack: interpreter directive changed from "/bin/bash" to "/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/00abkzag1iqr6fiwbad4x2qm7il3gxb1-cadence...
postPatchMkspecs
postPatchMkspecs
/nix/store/00abkzag1iqr6fiwbad4x2qm7il3gxb1-cadence
```
