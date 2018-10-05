From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hol_light: 2017-07-06 -> 2018-09-30
Date: Fri, 05 Oct 2018 14:57:29 +0000
Message-ID: <47918.c427394710@nixpkgs.nixlore.dev>
In-Reply-To: <47918@nixpkgs.nixlore.dev>
References: <47918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47918#issuecomment-427394710
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47918&attempt_id=312598ae-547b-4ca2-a943-e816f637e64a)

Attempted: hol_light

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/xn3w3gga9hf1vzjm70qdyr8qd7ldr9cq-hol_light-2018-09-30
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xn3w3gga9hf1vzjm70qdyr8qd7ldr9cq-hol_light-2018-09-30/lib  /nix/store/xn3w3gga9hf1vzjm70qdyr8qd7ldr9cq-hol_light-2018-09-30/bin
patching script interpreter paths in /nix/store/xn3w3gga9hf1vzjm70qdyr8qd7ldr9cq-hol_light-2018-09-30
/nix/store/xn3w3gga9hf1vzjm70qdyr8qd7ldr9cq-hol_light-2018-09-30/lib/hol_light/holtest: interpreter directive changed from "/bin/bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
/nix/store/xn3w3gga9hf1vzjm70qdyr8qd7ldr9cq-hol_light-2018-09-30/lib/hol_light/miz3/bin/miz3: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/xn3w3gga9hf1vzjm70qdyr8qd7ldr9cq-hol_light-2018-09-30/lib/hol_light/holtest_parallel: interpreter directive changed from "/bin/bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
/nix/store/xn3w3gga9hf1vzjm70qdyr8qd7ldr9cq-hol_light-2018-09-30/bin/hol_light: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/xn3w3gga9hf1vzjm70qdyr8qd7ldr9cq-hol_light-2018-09-30...
/nix/store/xn3w3gga9hf1vzjm70qdyr8qd7ldr9cq-hol_light-2018-09-30
```
