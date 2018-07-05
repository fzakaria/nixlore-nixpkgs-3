From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fricas: 1.3.3 -> 1.3.4
Date: Thu, 05 Jul 2018 17:37:31 +0000
Message-ID: <43023.c402798876@nixpkgs.nixlore.dev>
In-Reply-To: <43023@nixpkgs.nixlore.dev>
References: <43023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43023#issuecomment-402798876
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43023&attempt_id=1073b345-4e6b-4f9f-8eb0-4c86781adbc3)

Attempted: fricas

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/2l8fq263yfmraz6jzr5jpjaiyj8wysc1-fricas-1.3.4
/nix/store/2l8fq263yfmraz6jzr5jpjaiyj8wysc1-fricas-1.3.4/bin/efricas: interpreter directive changed from "/bin/sh -" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh -"
/nix/store/2l8fq263yfmraz6jzr5jpjaiyj8wysc1-fricas-1.3.4/bin/fricas: interpreter directive changed from "/bin/sh -" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh -"
/nix/store/2l8fq263yfmraz6jzr5jpjaiyj8wysc1-fricas-1.3.4/lib/fricas/target/aarch64-unknown-linux-gnu/bin/fricas: interpreter directive changed from "/bin/sh -" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh -"
basename: invalid option -- 'f'
Try 'basename --help' for more information.
/nix/store/2l8fq263yfmraz6jzr5jpjaiyj8wysc1-fricas-1.3.4/lib/fricas/target/aarch64-unknown-linux-gnu/lib/htsearch: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/2l8fq263yfmraz6jzr5jpjaiyj8wysc1-fricas-1.3.4/lib/fricas/target/aarch64-unknown-linux-gnu/lib/SPADEDIT: interpreter directive changed from " /bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/2l8fq263yfmraz6jzr5jpjaiyj8wysc1-fricas-1.3.4...
/nix/store/2l8fq263yfmraz6jzr5jpjaiyj8wysc1-fricas-1.3.4
```
