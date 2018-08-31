From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beam-packages: default erlangR19 -> erlangR20
Date: Fri, 31 Aug 2018 20:50:26 +0000
Message-ID: <44640.c417785614@nixpkgs.nixlore.dev>
In-Reply-To: <44640@nixpkgs.nixlore.dev>
References: <44640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44640#issuecomment-417785614
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44640&attempt_id=631717ec-f087-4946-89f1-20071deaaad6)

Attempted: cuter

Partial log (click to expand)
```
/nix/store/wh6hgaiqgp97n944kj23bjm3nsq4zp5z-cuter-0.1/lib/erlang/lib/cuter-0.1/example.sh: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/wh6hgaiqgp97n944kj23bjm3nsq4zp5z-cuter-0.1/lib/erlang/lib/cuter-0.1/test/python_test: interpreter directive changed from "/usr/bin/env python" to "/nix/store/s9mj8zzg7b0zj7s0k4rx3hdsiayr3ckn-python-2.7.15/bin/python"
/nix/store/wh6hgaiqgp97n944kj23bjm3nsq4zp5z-cuter-0.1/lib/erlang/lib/cuter-0.1/test/eunit_test: interpreter directive changed from "/usr/bin/env python" to "/nix/store/s9mj8zzg7b0zj7s0k4rx3hdsiayr3ckn-python-2.7.15/bin/python"
/nix/store/wh6hgaiqgp97n944kj23bjm3nsq4zp5z-cuter-0.1/lib/erlang/lib/cuter-0.1/test/functional_test: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/wh6hgaiqgp97n944kj23bjm3nsq4zp5z-cuter-0.1/lib/erlang/lib/cuter-0.1/configure: interpreter directive changed from " /bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/wh6hgaiqgp97n944kj23bjm3nsq4zp5z-cuter-0.1/lib/erlang/lib/cuter-0.1/priv/cuter_interface.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/s9mj8zzg7b0zj7s0k4rx3hdsiayr3ckn-python-2.7.15/bin/python"
/nix/store/wh6hgaiqgp97n944kj23bjm3nsq4zp5z-cuter-0.1/lib/erlang/lib/cuter-0.1/priv/cuter_print.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/s9mj8zzg7b0zj7s0k4rx3hdsiayr3ckn-python-2.7.15/bin/python"
/nix/store/wh6hgaiqgp97n944kj23bjm3nsq4zp5z-cuter-0.1/lib/erlang/lib/cuter-0.1/priv/cuter_solve_offline.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/s9mj8zzg7b0zj7s0k4rx3hdsiayr3ckn-python-2.7.15/bin/python"
/nix/store/wh6hgaiqgp97n944kj23bjm3nsq4zp5z-cuter-0.1/lib/erlang/lib/cuter-0.1/cuter: interpreter directive changed from "/usr/bin/env python" to "/nix/store/s9mj8zzg7b0zj7s0k4rx3hdsiayr3ckn-python-2.7.15/bin/python"
/nix/store/wh6hgaiqgp97n944kj23bjm3nsq4zp5z-cuter-0.1
```
