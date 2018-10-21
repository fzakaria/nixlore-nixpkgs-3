From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: fix docbuild
Date: Sun, 21 Oct 2018 19:15:02 +0000
Message-ID: <48788.c431695831@nixpkgs.nixlore.dev>
In-Reply-To: <48788@nixpkgs.nixlore.dev>
References: <48788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48788#issuecomment-431695831
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48788&attempt_id=89c67d70-8733-4281-b7a6-820993216034)

Attempted: sage

Partial log (click to expand)
```
build/cythonized/sage/libs/ntl/ntl_mat_ZZ.cpp:1569:18: warning: 'PyObject* __pyx_f_4sage_4libs_3ntl_10ntl_mat_ZZ_string(char*)' defined but not used [-Wunused-function]
 static PyObject *__pyx_f_4sage_4libs_3ntl_10ntl_mat_ZZ_string(char *__pyx_v_s) {
                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
building of '/nix/store/b8psz31ps7rn097n4hdapglkgv0awqfx-python2.7-sagelib-8.4.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/b4msn518h7ah7f59d7pm0y4slphjsw1j-python-2.7.15-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gyvjl0mcq5g5dlgp77pnn18rdwjqnv95-sage-env.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qr4mc50nc4xgx84swj270apnyg5yl2xv-sage-with-env-8.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/78k494mllkyp7vg1f1n4qc9xhxzsgjfy-sage-8.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/j7md5fla2154lgs0lxwpi6gpmvw547qj-sage-wrapper-8.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/j7md5fla2154lgs0lxwpi6gpmvw547qj-sage-wrapper-8.4.drv' failed
```
