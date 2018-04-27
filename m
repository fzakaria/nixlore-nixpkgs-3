From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bundler: 1.14.6 -> 1.16.1
Date: Fri, 27 Apr 2018 12:39:57 +0000
Message-ID: <39597.c384958214@nixpkgs.nixlore.dev>
In-Reply-To: <39597@nixpkgs.nixlore.dev>
References: <39597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39597#issuecomment-384958214
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39597&attempt_id=1530558c-96bb-4a4d-8551-46851233654c)

Attempted: vagrant

Partial log (click to expand)
```
  Gem home: /nix/store/arniag4gf7r8v7075609bs30mlwshz96-ruby2.4.4-rest-client-2.0.2/lib/ruby/gems/2.4.0
Successfully installed rest-client-2.0.2
1 gem installed
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/arniag4gf7r8v7075609bs30mlwshz96-ruby2.4.4-rest-client-2.0.2
patching script interpreter paths in /nix/store/arniag4gf7r8v7075609bs30mlwshz96-ruby2.4.4-rest-client-2.0.2
/nix/store/arniag4gf7r8v7075609bs30mlwshz96-ruby2.4.4-rest-client-2.0.2/lib/ruby/gems/2.4.0/gems/rest-client-2.0.2/bin/restclient: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/qpjg6751fxzg9xrpr7q5p7x0y9sq4m5d-ruby-2.4.4/bin/ruby"
checking for references to /build in /nix/store/arniag4gf7r8v7075609bs30mlwshz96-ruby2.4.4-rest-client-2.0.2...
cannot build derivation '/nix/store/c3k4rmhxdsl12vmzpwqw9q6iv68gclcn-vagrant-2.0.4.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/c3k4rmhxdsl12vmzpwqw9q6iv68gclcn-vagrant-2.0.4.drv' failed
```
