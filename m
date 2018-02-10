From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openmpi: 1.10.7->3.0.0, add markuskowa as maintainer
Date: Sat, 10 Feb 2018 11:26:52 +0000
Message-ID: <34065.c364645014@nixpkgs.nixlore.dev>
In-Reply-To: <34065@nixpkgs.nixlore.dev>
References: <34065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34065#issuecomment-364645014
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34065&attempt_id=5eb4bf4e-b29e-4d7b-8af6-b47c4e8eb8c0)

Partial log (click to expand)
```
/nix/store/fhxz0jp7l0gcz9sz81pd9x2h95byah2l-hdf5-1.10.1/bin/h5pcc: interpreter directive changed from " /bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/fhxz0jp7l0gcz9sz81pd9x2h95byah2l-hdf5-1.10.1/bin/h5redeploy: interpreter directive changed from " /bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/fhxz0jp7l0gcz9sz81pd9x2h95byah2l-hdf5-1.10.1/share/hdf5_examples/c/run-c-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/fhxz0jp7l0gcz9sz81pd9x2h95byah2l-hdf5-1.10.1/share/hdf5_examples/run-all-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/fhxz0jp7l0gcz9sz81pd9x2h95byah2l-hdf5-1.10.1/share/hdf5_examples/hl/c/run-hlc-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/fhxz0jp7l0gcz9sz81pd9x2h95byah2l-hdf5-1.10.1/share/hdf5_examples/hl/run-hl-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-hdf5-1.10.1.drv-0 in /nix/store/fhxz0jp7l0gcz9sz81pd9x2h95byah2l-hdf5-1.10.1...
building of ‘/nix/store/5hj3cr14s8cg0xy54azaaa79sbssdpdb-python3.6-mpi4py-3.0.0.drv’ timed out after 3600 seconds
cannot build derivation ‘/nix/store/lgmg9xkd4majq0kv52gh89jj52wj0qv0-python3.6-h5py-2.7.1.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/lgmg9xkd4majq0kv52gh89jj52wj0qv0-python3.6-h5py-2.7.1.drv’ failed
```
