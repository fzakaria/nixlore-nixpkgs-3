From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-filters: 1.20.3 -> 1.20.4
Date: Wed, 18 Jul 2018 23:21:49 +0000
Message-ID: <43780.c406104085@nixpkgs.nixlore.dev>
In-Reply-To: <43780@nixpkgs.nixlore.dev>
References: <43780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43780#issuecomment-406104085
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43780&attempt_id=4a5e13dc-85ac-40d6-9fe8-2a48d424453c)

Attempted: cups-filters

Partial log (click to expand)
```
/nix/store/x9ry08m07p55yfbxq3bwhk4fqbfw1crq-cups-filters-1.20.4/lib/cups/filter/.imageubrltoindexv3-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/bash"
/nix/store/x9ry08m07p55yfbxq3bwhk4fqbfw1crq-cups-filters-1.20.4/lib/cups/filter/.imagetops-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
/nix/store/x9ry08m07p55yfbxq3bwhk4fqbfw1crq-cups-filters-1.20.4/lib/cups/filter/.imagetobrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/bash"
/nix/store/x9ry08m07p55yfbxq3bwhk4fqbfw1crq-cups-filters-1.20.4/lib/cups/filter/.gstopxl-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
/nix/store/x9ry08m07p55yfbxq3bwhk4fqbfw1crq-cups-filters-1.20.4/lib/cups/filter/.gstopdf-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
/nix/store/x9ry08m07p55yfbxq3bwhk4fqbfw1crq-cups-filters-1.20.4/lib/cups/filter/.brftopagedbrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/bash"
/nix/store/x9ry08m07p55yfbxq3bwhk4fqbfw1crq-cups-filters-1.20.4/lib/cups/filter/.brftoembosser-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/x9ry08m07p55yfbxq3bwhk4fqbfw1crq-cups-filters-1.20.4...
moving /nix/store/x9ry08m07p55yfbxq3bwhk4fqbfw1crq-cups-filters-1.20.4/sbin/* to /nix/store/x9ry08m07p55yfbxq3bwhk4fqbfw1crq-cups-filters-1.20.4/bin
/nix/store/x9ry08m07p55yfbxq3bwhk4fqbfw1crq-cups-filters-1.20.4
```
