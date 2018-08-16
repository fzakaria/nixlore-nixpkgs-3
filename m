From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 2.5.2 -> 2.6.0
Date: Thu, 16 Aug 2018 19:57:44 +0000
Message-ID: <45142.c413666190@nixpkgs.nixlore.dev>
In-Reply-To: <45142@nixpkgs.nixlore.dev>
References: <45142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45142#issuecomment-413666190
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45142&attempt_id=249e7086-bb71-49c0-be11-6571d20f459e)

Attempted: singularity

Partial log (click to expand)
```
/nix/store/blm1va5kmymw7cg209njkr2vgcs7qxk4-singularity-2.6.0/libexec/singularity/handlers/archive-cpio.sh: interpreter directive changed from "/bin/bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
/nix/store/blm1va5kmymw7cg209njkr2vgcs7qxk4-singularity-2.6.0/libexec/singularity/handlers/image-http.sh: interpreter directive changed from "/bin/bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
/nix/store/blm1va5kmymw7cg209njkr2vgcs7qxk4-singularity-2.6.0/libexec/singularity/handlers/archive-tar.sh: interpreter directive changed from "/bin/bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
/nix/store/blm1va5kmymw7cg209njkr2vgcs7qxk4-singularity-2.6.0/libexec/singularity/helpers/image.sh: interpreter directive changed from "/bin/bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
/nix/store/blm1va5kmymw7cg209njkr2vgcs7qxk4-singularity-2.6.0/libexec/singularity/helpers/apps/list.sh: interpreter directive changed from "/bin/bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
/nix/store/blm1va5kmymw7cg209njkr2vgcs7qxk4-singularity-2.6.0/libexec/singularity/helpers/help.sh: interpreter directive changed from "/bin/bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
/nix/store/blm1va5kmymw7cg209njkr2vgcs7qxk4-singularity-2.6.0/libexec/singularity/helpers/check.sh: interpreter directive changed from "/bin/bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
/nix/store/blm1va5kmymw7cg209njkr2vgcs7qxk4-singularity-2.6.0/libexec/singularity/helpers/inspect.sh: interpreter directive changed from "/bin/bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
/nix/store/blm1va5kmymw7cg209njkr2vgcs7qxk4-singularity-2.6.0/bin/run-singularity: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/blm1va5kmymw7cg209njkr2vgcs7qxk4-singularity-2.6.0/bin/singularity: interpreter directive changed from "/bin/bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
```
