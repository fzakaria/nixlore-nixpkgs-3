From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 1.1.442 -> 1.1.456
Date: Thu, 30 Aug 2018 14:49:41 +0000
Message-ID: <45781.c417347230@nixpkgs.nixlore.dev>
In-Reply-To: <45781@nixpkgs.nixlore.dev>
References: <45781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45781#issuecomment-417347230
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45781&attempt_id=5b8510cc-b26b-424c-a1f3-64100d824dc9)

Attempted: rstudio

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/ybkl3c4byjdiirfg860150p8w1bb3562-RStudio-1.1.456
/nix/store/ybkl3c4byjdiirfg860150p8w1bb3562-RStudio-1.1.456/bin/rstudio-backtrace.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/ybkl3c4byjdiirfg860150p8w1bb3562-RStudio-1.1.456/bin/postback/askpass-passthrough: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/ybkl3c4byjdiirfg860150p8w1bb3562-RStudio-1.1.456/bin/postback/rpostback-askpass: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/ybkl3c4byjdiirfg860150p8w1bb3562-RStudio-1.1.456/bin/postback/rpostback-editfile: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/ybkl3c4byjdiirfg860150p8w1bb3562-RStudio-1.1.456/bin/postback/rpostback-gitssh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/ybkl3c4byjdiirfg860150p8w1bb3562-RStudio-1.1.456/bin/postback/rpostback-pdfviewer: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/ybkl3c4byjdiirfg860150p8w1bb3562-RStudio-1.1.456/bin/r-ldpath: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/ybkl3c4byjdiirfg860150p8w1bb3562-RStudio-1.1.456...
postPatchMkspecs
```
