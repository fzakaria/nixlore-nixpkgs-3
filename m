From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvmsync: init at 3.3.2
Date: Sun, 25 Mar 2018 13:18:39 +0000
Message-ID: <33238.c375969925@nixpkgs.nixlore.dev>
In-Reply-To: <33238@nixpkgs.nixlore.dev>
References: <33238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33238#issuecomment-375969925
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33238&attempt_id=0b4ba679-69ad-46ab-8b40-c24cdc9453f5)

Attempted: lvmsync

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cbc05p8cqvx9v4alzpv98lhbpzcxp9x7-ruby2.4.3-lvmsync-3.3.2
patching script interpreter paths in /nix/store/cbc05p8cqvx9v4alzpv98lhbpzcxp9x7-ruby2.4.3-lvmsync-3.3.2
/nix/store/cbc05p8cqvx9v4alzpv98lhbpzcxp9x7-ruby2.4.3-lvmsync-3.3.2/lib/ruby/gems/2.4.0/gems/lvmsync-3.3.2/bin/lvmsync: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/lr0p29y4gsy9n59cdqspybfbld76bqxv-ruby-2.4.3/bin/ruby"
checking for references to /build in /nix/store/cbc05p8cqvx9v4alzpv98lhbpzcxp9x7-ruby2.4.3-lvmsync-3.3.2...
building '/nix/store/dp9qly97ncp857z8w6ip6whc8dfw4qn3-lvmsync-3.3.2-gems.drv'...
created 20 symlinks in user environment
building '/nix/store/74m6vvw9akyhp8711z0yanclngsb14sd-lvmsync-3.3.2.drv'...
installing
/nix/store/sxpw2dxzqnq3z8v5x2py8011j5q34inw-lvmsync-3.3.2
```
