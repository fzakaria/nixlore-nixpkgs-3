From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.h5py: 2.7.1 -> 2.8.0
Date: Wed, 06 Jun 2018 15:01:48 +0000
Message-ID: <41581.c395100882@nixpkgs.nixlore.dev>
In-Reply-To: <41581@nixpkgs.nixlore.dev>
References: <41581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41581#issuecomment-395100882
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41581&attempt_id=774cf021-1883-4644-af41-10f932df1ca6)

Attempted: pythonPackages.h5py, python3Packages.h5py

Partial log (click to expand)
```
khavkine1.cpp: In function ‘PyObject* __pyx_f_9khavkine1___pyx_unpickle_T__set_state(__pyx_obj_9khavkine1_T*, PyObject*)’:
khavkine1.cpp:1914:7: warning: ‘__pyx_t_2’ may be used uninitialized in this function [-Wmaybe-uninitialized]
   int __pyx_t_2[1];
       ^~~~~~~~~
==============================
building of '/nix/store/n3pfmiijz0b0gz8kv518ns8k9hmp32j2-python2.7-Cython-0.28.2.drv' timed out after 3600 seconds
building of '/nix/store/zv7lw4zimiab12abjx26c7l6djv037mq-python3.6-Cython-0.28.2.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/fxjqw37jvzhf2qj4b1l8clib5xmn7swv-python2.7-h5py-2.8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m9b6z19p9aj8rx47yhm88szv4pcsymab-python3.6-h5py-2.8.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/fxjqw37jvzhf2qj4b1l8clib5xmn7swv-python2.7-h5py-2.8.0.drv', '/nix/store/m9b6z19p9aj8rx47yhm88szv4pcsymab-python3.6-h5py-2.8.0.drv' failed
```
