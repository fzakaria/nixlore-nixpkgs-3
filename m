From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] puppet-lint: init at 2.3.6
Date: Sun, 19 Aug 2018 09:54:06 +0000
Message-ID: <44977.c414116631@nixpkgs.nixlore.dev>
In-Reply-To: <44977@nixpkgs.nixlore.dev>
References: <44977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44977#issuecomment-414116631
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44977&attempt_id=8b6a9464-8da0-443b-864d-3cbc6d1d972a)

Attempted: puppet-lint

Partial log (click to expand)
```
1 gem installed
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ysj9mlgq0bhain33x8yrvisp521bwyap-ruby2.4.4-puppet-lint-2.3.6
patching script interpreter paths in /nix/store/ysj9mlgq0bhain33x8yrvisp521bwyap-ruby2.4.4-puppet-lint-2.3.6
/nix/store/ysj9mlgq0bhain33x8yrvisp521bwyap-ruby2.4.4-puppet-lint-2.3.6/lib/ruby/gems/2.4.0/gems/puppet-lint-2.3.6/bin/puppet-lint: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/kshzlf4z10qfwgd0la52xidyl47dipj3-ruby-2.4.4/bin/ruby"
checking for references to /build in /nix/store/ysj9mlgq0bhain33x8yrvisp521bwyap-ruby2.4.4-puppet-lint-2.3.6...
building '/nix/store/w6595qvjjl8qp1368kjjzzvngdqsi1za-puppet-lint-2.3.6.drv'...
created 9 symlinks in user environment
building '/nix/store/yxkdv8566nzqj0pkcqr83s4aj2mpc8nl-puppet-lint-2.3.6.drv'...
/nix/store/5h52l653k52cxyvadrppzfxq81sqf3zp-puppet-lint-2.3.6
```
