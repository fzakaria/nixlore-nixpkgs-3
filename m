From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.rhdf5: fix installation
Date: Tue, 10 Jul 2018 16:52:25 +0000
Message-ID: <43287.c403892323@nixpkgs.nixlore.dev>
In-Reply-To: <43287@nixpkgs.nixlore.dev>
References: <43287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43287#issuecomment-403892323
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43287&attempt_id=752a6d93-680a-4973-9f16-a3b513e150f9)

Attempted: rPackages.rhdf5

Partial log (click to expand)
```
** testing if installed package can be loaded
* DONE (rhdf5)
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/37q0m8p9p90q9pswv71m5fxc5gq45jk7-r-rhdf5-2.25.4
shrinking /nix/store/37q0m8p9p90q9pswv71m5fxc5gq45jk7-r-rhdf5-2.25.4/library/rhdf5/libs/rhdf5.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/37q0m8p9p90q9pswv71m5fxc5gq45jk7-r-rhdf5-2.25.4
/nix/store/37q0m8p9p90q9pswv71m5fxc5gq45jk7-r-rhdf5-2.25.4/library/rhdf5/downloadHDF5/downloadHDF5.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/37q0m8p9p90q9pswv71m5fxc5gq45jk7-r-rhdf5-2.25.4...
/nix/store/37q0m8p9p90q9pswv71m5fxc5gq45jk7-r-rhdf5-2.25.4
```
