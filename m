From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gource: 0.47 -> 0.48
Date: Thu, 08 Mar 2018 21:47:31 +0000
Message-ID: <36567.c371635662@nixpkgs.nixlore.dev>
In-Reply-To: <36567@nixpkgs.nixlore.dev>
References: <36567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36567#issuecomment-371635662
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36567&attempt_id=21bb2718-cfab-4f07-810c-c33b47d4d31c)

Partial log (click to expand)
```
/tmp/nix-build-glm-0.9.8.5.drv-0/source/glm/detail/func_integer.inl:326:196: warning: 'long long' is a C++11 extension [-Wc++11-long-long]
                x = detail::compute_bitfieldBitCountStep<typename detail::make_unsigned<T>::type, P, vecType, detail::is_aligned<P>::value, sizeof(T) * 8>= 64>::call(x, typename detail::make_unsigned<T>::type(0x00000000FFFFFFFFull), typename detail::make_unsigned<T>::type(32));
                                                                                                                                                                                                                 ^
22 warnings and 2 errors generated.
make[2]: *** [glm/CMakeFiles/glm_dummy.dir/build.make:87: glm/CMakeFiles/glm_dummy.dir/detail/glm.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:86: glm/CMakeFiles/glm_dummy.dir/all] Error 2
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/n2xw0zqkr3j2c45g8wlkb71p82m282bi-glm-0.9.8.5.drv' failed with exit code 2
cannot build derivation '/nix/store/8y09f1w9m4d2kgp919idh10fwdcwj1k6-gource-0.48.drv': 1 dependencies couldn't be built
error: build of '/nix/store/8y09f1w9m4d2kgp919idh10fwdcwj1k6-gource-0.48.drv' failed
```
