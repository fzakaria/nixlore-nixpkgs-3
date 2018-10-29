From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.0.2 -> 7.1.2
Date: Mon, 29 Oct 2018 16:17:41 +0000
Message-ID: <49386.c433974542@nixpkgs.nixlore.dev>
In-Reply-To: <49386@nixpkgs.nixlore.dev>
References: <49386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49386#issuecomment-433974542
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49386&attempt_id=a17db3b3-0988-4c05-b9c4-92252b339726)

Attempted: tribler

Partial log (click to expand)
```
/nix/store/1avd25mx8f55nh78gfc67h17kdg0i41x-tribler-7.1.2/Tribler/Core/DecentralizedTracking/pymdht/release_tools/get_nodes_from_state.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python"
/nix/store/1avd25mx8f55nh78gfc67h17kdg0i41x-tribler-7.1.2/Tribler/Core/DecentralizedTracking/pymdht/release_tools/crawl24.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python"
/nix/store/1avd25mx8f55nh78gfc67h17kdg0i41x-tribler-7.1.2/Tribler/Core/DecentralizedTracking/pymdht/release_tools/check_bootstrap.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python"
/nix/store/1avd25mx8f55nh78gfc67h17kdg0i41x-tribler-7.1.2/Tribler/Core/DecentralizedTracking/pymdht/geo/geolitecityupdate.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/1avd25mx8f55nh78gfc67h17kdg0i41x-tribler-7.1.2/Tribler/Core/DecentralizedTracking/pymdht/profiler/parser.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python"
/nix/store/1avd25mx8f55nh78gfc67h17kdg0i41x-tribler-7.1.2/Tribler/Core/DecentralizedTracking/pymdht/profiler/conductor_spy.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python"
/nix/store/1avd25mx8f55nh78gfc67h17kdg0i41x-tribler-7.1.2/Tribler/Core/DecentralizedTracking/pymdht/profiler/plotter.py: interpreter directive changed from " /usr/bin/python" to "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python"
/nix/store/1avd25mx8f55nh78gfc67h17kdg0i41x-tribler-7.1.2/Tribler/Core/DecentralizedTracking/pymdht/profiler/get_infohashes.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python"
/nix/store/1avd25mx8f55nh78gfc67h17kdg0i41x-tribler-7.1.2/Tribler/Core/DecentralizedTracking/pymdht/run_pymdht_node.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python"
checking for references to /build in /nix/store/1avd25mx8f55nh78gfc67h17kdg0i41x-tribler-7.1.2...
```
