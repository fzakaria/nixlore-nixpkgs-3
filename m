From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RStudio 1.2 preview init
Date: Sat, 03 Nov 2018 19:05:48 +0000
Message-ID: <49701.c435613043@nixpkgs.nixlore.dev>
In-Reply-To: <49701@nixpkgs.nixlore.dev>
References: <49701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49701#issuecomment-435613043
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49701&attempt_id=1b67c2eb-6d8c-4092-9865-2c74e9adf014)

Attempted: rstudio-preview

Partial log (click to expand)
```
/nix/store/rxldjgjix0bjn1hxz8qkyb8ik3qrds2n-RStudio-preview-f33fb2b2f1/bin/r-ldpath: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/rxldjgjix0bjn1hxz8qkyb8ik3qrds2n-RStudio-preview-f33fb2b2f1/bin/rstudio-backtrace.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/rxldjgjix0bjn1hxz8qkyb8ik3qrds2n-RStudio-preview-f33fb2b2f1/bin/postback/askpass-passthrough: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/rxldjgjix0bjn1hxz8qkyb8ik3qrds2n-RStudio-preview-f33fb2b2f1/bin/postback/rpostback-editfile: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/rxldjgjix0bjn1hxz8qkyb8ik3qrds2n-RStudio-preview-f33fb2b2f1/bin/postback/rpostback-gitssh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/rxldjgjix0bjn1hxz8qkyb8ik3qrds2n-RStudio-preview-f33fb2b2f1/bin/postback/rpostback-askpass: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/rxldjgjix0bjn1hxz8qkyb8ik3qrds2n-RStudio-preview-f33fb2b2f1/bin/postback/rpostback-pdfviewer: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/rxldjgjix0bjn1hxz8qkyb8ik3qrds2n-RStudio-preview-f33fb2b2f1...
postPatchMkspecs
/nix/store/rxldjgjix0bjn1hxz8qkyb8ik3qrds2n-RStudio-preview-f33fb2b2f1
```
