From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler: 1.14.6 -> 1.16.1
Date: Wed, 07 Mar 2018 10:03:55 +0000
Message-ID: <36409.c371087661@nixpkgs.nixlore.dev>
In-Reply-To: <36409@nixpkgs.nixlore.dev>
References: <36409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36409#issuecomment-371087661
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36409&attempt_id=d695f233-059e-48ab-9926-226bc7ec9582)

Partial log (click to expand)
```
/nix/store/b4ywzz86qbf4vc4y9bnbr9fvk93ab73z-ruby2.4.3-gpgme-2.0.13/lib/ruby/gems/2.4.0/gems/gpgme-2.0.13/examples/genkey.rb: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/dns77vf9frhd2s2xvcdd47rs2l08nqin-ruby-2.4.3/bin/ruby"
/nix/store/b4ywzz86qbf4vc4y9bnbr9fvk93ab73z-ruby2.4.3-gpgme-2.0.13/lib/ruby/gems/2.4.0/gems/gpgme-2.0.13/examples/keylist.rb: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/dns77vf9frhd2s2xvcdd47rs2l08nqin-ruby-2.4.3/bin/ruby"
/nix/store/b4ywzz86qbf4vc4y9bnbr9fvk93ab73z-ruby2.4.3-gpgme-2.0.13/lib/ruby/gems/2.4.0/gems/gpgme-2.0.13/examples/verify.rb: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/dns77vf9frhd2s2xvcdd47rs2l08nqin-ruby-2.4.3/bin/ruby"
/nix/store/b4ywzz86qbf4vc4y9bnbr9fvk93ab73z-ruby2.4.3-gpgme-2.0.13/lib/ruby/gems/2.4.0/gems/gpgme-2.0.13/examples/sign.rb: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/dns77vf9frhd2s2xvcdd47rs2l08nqin-ruby-2.4.3/bin/ruby"
/nix/store/b4ywzz86qbf4vc4y9bnbr9fvk93ab73z-ruby2.4.3-gpgme-2.0.13/lib/ruby/gems/2.4.0/gems/gpgme-2.0.13/examples/edit.rb: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/dns77vf9frhd2s2xvcdd47rs2l08nqin-ruby-2.4.3/bin/ruby"
checking for references to /tmp/nix-build-ruby2.4.3-gpgme-2.0.13.drv-0 in /nix/store/b4ywzz86qbf4vc4y9bnbr9fvk93ab73z-ruby2.4.3-gpgme-2.0.13...
wrong ELF type
cannot build derivation ‘/nix/store/c9vjjbng1j4390yvaldlya96n17cdf23-gitlab-env-10.3.4.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/zyw2b36090jlr5fmi8vazz1gdaz0lkig-gitlab-10.3.4.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/zyw2b36090jlr5fmi8vazz1gdaz0lkig-gitlab-10.3.4.drv’ failed
```
