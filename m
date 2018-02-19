From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: 3.6.10 -> 3.6.15 (and various improvements)
Date: Mon, 19 Feb 2018 20:59:24 +0000
Message-ID: <35194.c366801386@nixpkgs.nixlore.dev>
In-Reply-To: <35194@nixpkgs.nixlore.dev>
References: <35194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35194#issuecomment-366801386
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35194&attempt_id=d5175781-0a22-4c3b-af66-ab949ca33e98)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/d3h236aj5v5b6k6wxvm97qw8j6rylmn1-system-units.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/ccfvm30bgdc83ir52mzdrmsimr4i308d-user-units.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/9rid6lcz2iczg0n6lz9as3c0052ihg66-etc.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/pn96s0an8pf412d03n1x1a84y878fhk7-nixos-system-one--18.03.git.bafbac5.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/kgpjd1lp02m9fpnvbb0id6dxr7cd7b35-closure-info.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/y4br5bq31k6cwldilkx80hakghkh9prx-run-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/q98jvyddc2ac9sfy5vypb0nki0brw98l-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/2fkjv8s557a9p06kjbbxm4fyn3nh6ggc-nixos-test-driver-rabbitmq.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/6kac03c4jraxigb7v5lyczvjnpjrs99j-vm-test-run-rabbitmq.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/6kac03c4jraxigb7v5lyczvjnpjrs99j-vm-test-run-rabbitmq.drv’ failed
```
