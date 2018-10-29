From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 1.1.456 -> 1.1.463
Date: Mon, 29 Oct 2018 18:46:27 +0000
Message-ID: <49397.c434033165@nixpkgs.nixlore.dev>
In-Reply-To: <49397@nixpkgs.nixlore.dev>
References: <49397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49397#issuecomment-434033165
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49397&attempt_id=dc856bcd-9c81-4d78-a890-d79af6cb46ec)

Attempted: rstudio

Partial log (click to expand)
```
/nix/store/ynyrm3lpvf2rrb4z9886xyb0f3ry2di9-RStudio-1.1.463/bin/r-ldpath: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/ynyrm3lpvf2rrb4z9886xyb0f3ry2di9-RStudio-1.1.463/bin/rstudio-backtrace.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/ynyrm3lpvf2rrb4z9886xyb0f3ry2di9-RStudio-1.1.463/bin/postback/askpass-passthrough: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/ynyrm3lpvf2rrb4z9886xyb0f3ry2di9-RStudio-1.1.463/bin/postback/rpostback-editfile: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/ynyrm3lpvf2rrb4z9886xyb0f3ry2di9-RStudio-1.1.463/bin/postback/rpostback-gitssh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/ynyrm3lpvf2rrb4z9886xyb0f3ry2di9-RStudio-1.1.463/bin/postback/rpostback-askpass: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/ynyrm3lpvf2rrb4z9886xyb0f3ry2di9-RStudio-1.1.463/bin/postback/rpostback-pdfviewer: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/ynyrm3lpvf2rrb4z9886xyb0f3ry2di9-RStudio-1.1.463...
postPatchMkspecs
/nix/store/ynyrm3lpvf2rrb4z9886xyb0f3ry2di9-RStudio-1.1.463
```
