From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvmsync: init at 3.3.2
Date: Sun, 25 Mar 2018 13:19:14 +0000
Message-ID: <33238.c375969959@nixpkgs.nixlore.dev>
In-Reply-To: <33238@nixpkgs.nixlore.dev>
References: <33238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33238#issuecomment-375969959
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33238&attempt_id=ba19c221-ec92-448d-99b5-5513940a0e00)

Attempted: lvmsync

Partial log (click to expand)
```
Successfully installed lvmsync-3.3.2
1 gem installed
post-installation fixup
patching script interpreter paths in /nix/store/kp5bl36hp893p1r72x4r8llgn51vz5zb-ruby2.4.3-lvmsync-3.3.2
/nix/store/kp5bl36hp893p1r72x4r8llgn51vz5zb-ruby2.4.3-lvmsync-3.3.2/lib/ruby/gems/2.4.0/gems/lvmsync-3.3.2/bin/lvmsync: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/cb3v34in3h9ay5bbs48n6dd3zwxm9l5q-ruby-2.4.3/bin/ruby"
building '/nix/store/8bs356n1mc7ywk252aqg3rhfa36lpmw3-lvmsync-3.3.2-gems.drv'...
created 20 symlinks in user environment
building '/nix/store/p61mi5kj3zjsmcmlaarr9hmz83dkavfw-lvmsync-3.3.2.drv'...
installing
/nix/store/8g5zpfzk4yqqpk4sgnlliqa77nfd8ljr-lvmsync-3.3.2
```
