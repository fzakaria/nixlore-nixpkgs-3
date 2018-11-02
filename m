From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yoda: 1.7.1 -> 1.7.3
Date: Fri, 02 Nov 2018 19:58:25 +0000
Message-ID: <49654.c435491702@nixpkgs.nixlore.dev>
In-Reply-To: <49654@nixpkgs.nixlore.dev>
References: <49654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49654#issuecomment-435491702
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49654&attempt_id=6033ffeb-4e21-4b3b-b52d-f86bbc6b4c83)

Attempted: yoda

Partial log (click to expand)
```
/nix/store/gyx32ivd18400d3231cln0xazsc8c5yv-yoda-1.7.3/bin/.yodacmp-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/74b1xd5srd6ja54xwznvbrd5hcfl6k1n-python-2.7.15/bin/python"
/nix/store/gyx32ivd18400d3231cln0xazsc8c5yv-yoda-1.7.3/bin/.yoda2yoda-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/74b1xd5srd6ja54xwznvbrd5hcfl6k1n-python-2.7.15/bin/python"
/nix/store/gyx32ivd18400d3231cln0xazsc8c5yv-yoda-1.7.3/bin/.yoda2flat-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/74b1xd5srd6ja54xwznvbrd5hcfl6k1n-python-2.7.15/bin/python"
/nix/store/gyx32ivd18400d3231cln0xazsc8c5yv-yoda-1.7.3/bin/.yoda2aida-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/74b1xd5srd6ja54xwznvbrd5hcfl6k1n-python-2.7.15/bin/python"
/nix/store/gyx32ivd18400d3231cln0xazsc8c5yv-yoda-1.7.3/bin/.yoda-config-wrapped: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/gyx32ivd18400d3231cln0xazsc8c5yv-yoda-1.7.3/bin/.flat2yoda-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/74b1xd5srd6ja54xwznvbrd5hcfl6k1n-python-2.7.15/bin/python"
/nix/store/gyx32ivd18400d3231cln0xazsc8c5yv-yoda-1.7.3/bin/.aida2yoda-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/74b1xd5srd6ja54xwznvbrd5hcfl6k1n-python-2.7.15/bin/python"
/nix/store/gyx32ivd18400d3231cln0xazsc8c5yv-yoda-1.7.3/bin/.aida2flat-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/74b1xd5srd6ja54xwznvbrd5hcfl6k1n-python-2.7.15/bin/python"
checking for references to /build in /nix/store/gyx32ivd18400d3231cln0xazsc8c5yv-yoda-1.7.3...
/nix/store/gyx32ivd18400d3231cln0xazsc8c5yv-yoda-1.7.3
```
