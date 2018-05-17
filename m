From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jhiccup: 2.0.8 -> 2.0.9
Date: Thu, 17 May 2018 13:59:08 +0000
Message-ID: <40671.c389876177@nixpkgs.nixlore.dev>
In-Reply-To: <40671@nixpkgs.nixlore.dev>
References: <40671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40671#issuecomment-389876177
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40671&attempt_id=f17cd560-45d7-4f7b-a6ab-8eef2924a88c)

Attempted: jhiccup

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1kksfbivgsibyb39qadp608cayrfzvig-jhiccup-2.0.9
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1kksfbivgsibyb39qadp608cayrfzvig-jhiccup-2.0.9/bin
patching script interpreter paths in /nix/store/1kksfbivgsibyb39qadp608cayrfzvig-jhiccup-2.0.9
/nix/store/1kksfbivgsibyb39qadp608cayrfzvig-jhiccup-2.0.9/bin/jHiccupLogProcessor: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/1kksfbivgsibyb39qadp608cayrfzvig-jhiccup-2.0.9/bin/jHiccup: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/1kksfbivgsibyb39qadp608cayrfzvig-jhiccup-2.0.9...
/nix/store/1kksfbivgsibyb39qadp608cayrfzvig-jhiccup-2.0.9
```
