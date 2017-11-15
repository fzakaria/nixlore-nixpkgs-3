From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mpi4py: 2.0.0 -> 3.0.0
Date: Wed, 15 Nov 2017 14:07:11 +0000
Message-ID: <31695.r76792038@nixpkgs.nixlore.dev>
In-Reply-To: <31695@nixpkgs.nixlore.dev>
References: <31695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31695#pullrequestreview-76792038
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
  /nix/store/vgapfdgsbh4znd2c396hk2c27ggvs0rz-mpi4py-3.0.0.tar.gz.drv
  /nix/store/bgvd1bswbklb1claf4s831szznqk07nc-python2.7-mpi4py-3.0.0.drv
these paths will be fetched (5.44 MiB download, 16.02 MiB unpacked):
  /nix/store/7ikakkxayhv0p6c7rv276q6sbz2kpa07-openmpi-1.10.7
fetching path ‘/nix/store/7ikakkxayhv0p6c7rv276q6sbz2kpa07-openmpi-1.10.7’...
unable to connect to ‘mac1’
unable to open SSH connection to ‘mac1’, trying other available machines...
building path(s) ‘/nix/store/l3xa1p4mzsh0nd52g8lhxaj4ybc90znp-mpi4py-3.0.0.tar.gz’
killing process 8776
error: a ‘x86_64-darwin’ is required to build ‘/nix/store/vgapfdgsbh4znd2c396hk2c27ggvs0rz-mpi4py-3.0.0.tar.gz.drv’, but I am a ‘x86_64-linux’
```
