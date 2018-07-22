From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appleseed: Fix non-executable items and Python bindings
Date: Sun, 22 Jul 2018 07:47:13 +0000
Message-ID: <43859.c406847858@nixpkgs.nixlore.dev>
In-Reply-To: <43859@nixpkgs.nixlore.dev>
References: <43859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43859#issuecomment-406847858
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43859&attempt_id=ad15c821-18d8-4cd8-9c2f-137e548d6e1a)

Attempted: appleseed, python.pkgs.appleseed

Partial log (click to expand)
```
common.copy /nix/store/8yvcncrdhyrdw46m6piirgh9d7yk1l03-boost-1.65.1-dev/include/boost/smart_ptr/detail/sp_has_sync.hpp
common.copy /nix/store/8yvcncrdhyrdw46m6piirgh9d7yk1l03-boost-1.65.1-dev/include/boost/smart_ptr/detail/sp_forward.hpp
common.copy /nix/store/8yvcncrdhyrdw46m6piirgh9d7yk1l03-boost-1.65.1-dev/include/boost/smart_ptr/detail/sp_disable_deprecated.hpp
common.copy /nix/store/8yvcncrdhyrdw46m6piirgh9d7yk1l03-boost-1.65.1-dev/include/boost/smart_ptr/detail/sp_counted_impl.hpp
common.copy /nix/store/8yvcncrdhyrdw46m6piirgh9d7yk1l03-boost-1.65.1-dev/include/boost/smart_ptr/detail/sp_counted_base_w32.hpp
common.copy /nix/store/8yvcncrdhyrdw46m6piirgh9d7yk1l03-boost-1.65.1-dev/include/boost/smart_ptr/detail/sp_counted_base_vacpp_ppc.hpp
common.copy /nix/store/8yvcncrdhyrdw46m6piirgh9d7yk1l03-boost-1.65.1-dev/include/boost/smart_ptr/detail/sp_counted_base_sync.hpp
building of '/nix/store/ccfbj7rzhb2f84rcmx7ql2zgzlfa6w08-boost-1.65.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/032igrdwppk5w9z82011kcbbg1qm4cvq-appleseed-1.9.0-beta.drv': 1 dependencies couldn't be built
error: build of '/nix/store/032igrdwppk5w9z82011kcbbg1qm4cvq-appleseed-1.9.0-beta.drv' failed
```
