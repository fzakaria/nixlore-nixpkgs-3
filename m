From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 2.4.2 -> 2.4.5
Date: Sat, 31 Mar 2018 03:14:07 +0000
Message-ID: <38163.c377661711@nixpkgs.nixlore.dev>
In-Reply-To: <38163@nixpkgs.nixlore.dev>
References: <38163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38163#issuecomment-377661711
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38163&attempt_id=b005cf0b-3ec0-4fc6-9267-9f453655990d)

Attempted: singularity

Partial log (click to expand)
```
/nix/store/893zy5r9ih8lp9p24s9l198jdjdwadj4-singularity-2.4.5/libexec/singularity/handlers/archive-cpio.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/893zy5r9ih8lp9p24s9l198jdjdwadj4-singularity-2.4.5/libexec/singularity/handlers/image-http.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/893zy5r9ih8lp9p24s9l198jdjdwadj4-singularity-2.4.5/libexec/singularity/handlers/archive-tar.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/893zy5r9ih8lp9p24s9l198jdjdwadj4-singularity-2.4.5/libexec/singularity/helpers/image.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/893zy5r9ih8lp9p24s9l198jdjdwadj4-singularity-2.4.5/libexec/singularity/helpers/apps/list.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/893zy5r9ih8lp9p24s9l198jdjdwadj4-singularity-2.4.5/libexec/singularity/helpers/help.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/893zy5r9ih8lp9p24s9l198jdjdwadj4-singularity-2.4.5/libexec/singularity/helpers/check.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/893zy5r9ih8lp9p24s9l198jdjdwadj4-singularity-2.4.5/libexec/singularity/helpers/inspect.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/893zy5r9ih8lp9p24s9l198jdjdwadj4-singularity-2.4.5/bin/run-singularity: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/893zy5r9ih8lp9p24s9l198jdjdwadj4-singularity-2.4.5/bin/singularity: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
```
