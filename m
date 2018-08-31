From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beam-packages: default erlangR19 -> erlangR20
Date: Fri, 31 Aug 2018 21:12:07 +0000
Message-ID: <44640.c417790405@nixpkgs.nixlore.dev>
In-Reply-To: <44640@nixpkgs.nixlore.dev>
References: <44640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44640#issuecomment-417790405
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44640&attempt_id=de274645-87b6-4f10-9908-949d3b5a4199)

Attempted: cuter

Partial log (click to expand)
```
/nix/store/fk2cai05l6g97mcw2awg2k3x8x06h35y-cuter-0.1/lib/erlang/lib/cuter-0.1/priv/cuter_solve_offline.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/6b6lzbq74g95j8qlbrdjzkn2ghh81mgy-python-2.7.15/bin/python"
/nix/store/fk2cai05l6g97mcw2awg2k3x8x06h35y-cuter-0.1/lib/erlang/lib/cuter-0.1/priv/cuter_print.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/6b6lzbq74g95j8qlbrdjzkn2ghh81mgy-python-2.7.15/bin/python"
/nix/store/fk2cai05l6g97mcw2awg2k3x8x06h35y-cuter-0.1/lib/erlang/lib/cuter-0.1/priv/cuter_interface.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/6b6lzbq74g95j8qlbrdjzkn2ghh81mgy-python-2.7.15/bin/python"
/nix/store/fk2cai05l6g97mcw2awg2k3x8x06h35y-cuter-0.1/lib/erlang/lib/cuter-0.1/test/eunit_test: interpreter directive changed from "/usr/bin/env python" to "/nix/store/6b6lzbq74g95j8qlbrdjzkn2ghh81mgy-python-2.7.15/bin/python"
/nix/store/fk2cai05l6g97mcw2awg2k3x8x06h35y-cuter-0.1/lib/erlang/lib/cuter-0.1/test/functional_test: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/fk2cai05l6g97mcw2awg2k3x8x06h35y-cuter-0.1/lib/erlang/lib/cuter-0.1/test/python_test: interpreter directive changed from "/usr/bin/env python" to "/nix/store/6b6lzbq74g95j8qlbrdjzkn2ghh81mgy-python-2.7.15/bin/python"
/nix/store/fk2cai05l6g97mcw2awg2k3x8x06h35y-cuter-0.1/lib/erlang/lib/cuter-0.1/example.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/fk2cai05l6g97mcw2awg2k3x8x06h35y-cuter-0.1/bin/.cuter-wrapped: interpreter directive changed from "/usr/bin/env python" to "/nix/store/6b6lzbq74g95j8qlbrdjzkn2ghh81mgy-python-2.7.15/bin/python"
checking for references to /build in /nix/store/fk2cai05l6g97mcw2awg2k3x8x06h35y-cuter-0.1...
/nix/store/fk2cai05l6g97mcw2awg2k3x8x06h35y-cuter-0.1
```
