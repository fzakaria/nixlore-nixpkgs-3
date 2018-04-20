From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 2.4.5 -> 2.4.6
Date: Fri, 20 Apr 2018 07:40:46 +0000
Message-ID: <39196.c383010948@nixpkgs.nixlore.dev>
In-Reply-To: <39196@nixpkgs.nixlore.dev>
References: <39196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39196#issuecomment-383010948
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39196&attempt_id=a31f5964-33ba-4438-8464-88d5e02e7498)

Attempted: singularity

Partial log (click to expand)
```
/nix/store/0rcn1kn4j7rmr0qn314g28vpa4xf230d-singularity-2.4.6/libexec/singularity/python/helpers/json/add.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/0rcn1kn4j7rmr0qn314g28vpa4xf230d-singularity-2.4.6/libexec/singularity/python/helpers/json/dump.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/0rcn1kn4j7rmr0qn314g28vpa4xf230d-singularity-2.4.6/libexec/singularity/python/helpers/json/delete.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/0rcn1kn4j7rmr0qn314g28vpa4xf230d-singularity-2.4.6/libexec/singularity/python/helpers/json/get.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/0rcn1kn4j7rmr0qn314g28vpa4xf230d-singularity-2.4.6/libexec/singularity/python/helpers/json/inspect.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/0rcn1kn4j7rmr0qn314g28vpa4xf230d-singularity-2.4.6/libexec/singularity/python/import.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/0rcn1kn4j7rmr0qn314g28vpa4xf230d-singularity-2.4.6/libexec/singularity/python/pull.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/0rcn1kn4j7rmr0qn314g28vpa4xf230d-singularity-2.4.6/libexec/singularity/python/size.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/0rcn1kn4j7rmr0qn314g28vpa4xf230d-singularity-2.4.6/libexec/singularity/functions: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/0rcn1kn4j7rmr0qn314g28vpa4xf230d-singularity-2.4.6/libexec/singularity/image-handler.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
```
