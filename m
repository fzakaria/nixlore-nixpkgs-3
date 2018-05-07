From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.2.1 -> 1.3.0
Date: Mon, 07 May 2018 05:54:21 +0000
Message-ID: <40067.c386964368@nixpkgs.nixlore.dev>
In-Reply-To: <40067@nixpkgs.nixlore.dev>
References: <40067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40067#issuecomment-386964368
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40067&attempt_id=88bbb64a-a48a-4966-b533-dbafecb414d9)

Attempted: qutebrowser

Partial log (click to expand)
```
[4112/17529] CC obj/third_party/boringssl/boringssl/pem_x509.o
[4113/17529] CC obj/third_party/boringssl/boringssl/x_val.o
[4114/17529] CXX obj/services/device/public/interfaces/interfaces_shared_cpp_sources/fingerprint.mojom-shared.o
[4115/17529] CC obj/third_party/boringssl/boringssl/pcy_lib.o
[4116/17529] CXX obj/sandbox/linux/sandbox_services/namespace_sandbox.o
building of '/nix/store/j8zfhsjxn7vkm8lzps9202wa0skjnygx-qtwebengine-5.10.1.drv' timed out after 3600 seconds
building of '/nix/store/yp0zcg31m0l8dfbljnzn4w6211g94w9j-qtwebkit-5.9.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/r0afw0psfx9xyllmbkd997fbr9jxyv3j-python3.6-PyQt-5.10.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/y60bdfjyy8sdia5cwx6zl9xf526pq5xp-qutebrowser-1.3.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/y60bdfjyy8sdia5cwx6zl9xf526pq5xp-qutebrowser-1.3.0.drv' failed
```
