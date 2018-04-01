From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seafile-client: 6.1.6 -> 6.1.7
Date: Sun, 01 Apr 2018 17:42:07 +0000
Message-ID: <38282.c377803645@nixpkgs.nixlore.dev>
In-Reply-To: <38282@nixpkgs.nixlore.dev>
References: <38282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38282#issuecomment-377803645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38282&attempt_id=bf233525-10a1-4d55-b12c-1b618a882a52)

Attempted: seafile-client

Partial log (click to expand)
```
[4779/17378] CC obj/third_party/libsrtp/libsrtp/cipher.o
[4780/17378] CXX obj/third_party/icu/bundled_icuuc/locavailable.o
[4781/17378] CXX obj/third_party/icu/bundled_icuuc/servls.o
[4782/17378] CXX obj/third_party/icu/bundled_icuuc/servlkf.o
[4783/17378] CXX obj/third_party/icu/bundled_icuuc/servnotf.o
[4784/17378] CXX obj/third_party/icu/bundled_icuuc/dictionarydata.o
[4785/17378] CC obj/third_party/libvpx/bundled_libvpx/dc_only_idct_add_neon.o
building of '/nix/store/fjdpckq6vi0va8yi2j82nrbrza01mm2a-qtwebengine-5.10.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/69p39dvx6ryanbdh7jachn4smygcbarp-seafile-client-6.1.7.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/69p39dvx6ryanbdh7jachn4smygcbarp-seafile-client-6.1.7.drv' failed
```
