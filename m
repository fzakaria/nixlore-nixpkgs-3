From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openmpi: 1.10.7->3.0.0, add markuskowa as maintainer
Date: Sat, 10 Feb 2018 21:07:52 +0000
Message-ID: <34065.c364692179@nixpkgs.nixlore.dev>
In-Reply-To: <34065@nixpkgs.nixlore.dev>
References: <34065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34065#issuecomment-364692179
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building of ‘/nix/store/5hj3cr14s8cg0xy54azaaa79sbssdpdb-python3.6-mpi4py-3.0.0.drv’ timed out after 3600 seconds
cannot build derivation ‘/nix/store/lgmg9xkd4majq0kv52gh89jj52wj0qv0-python3.6-h5py-2.7.1.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/lgmg9xkd4majq0kv52gh89jj52wj0qv0-python3.6-h5py-2.7.1.drv’ failed
```
I do not really understand why the build fails. Is this a hydra related problem? I can build everything locally.
