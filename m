From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvmsync: init at 3.3.2
Date: Sun, 25 Mar 2018 13:18:58 +0000
Message-ID: <33238.c375969945@nixpkgs.nixlore.dev>
In-Reply-To: <33238@nixpkgs.nixlore.dev>
References: <33238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33238#issuecomment-375969945
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33238&attempt_id=6b08c236-17f4-4271-a847-a5428318fd77)

Attempted: lvmsync

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kx6cf0251csxdryqgbvwfkm298yqjlxj-ruby2.4.3-lvmsync-3.3.2
patching script interpreter paths in /nix/store/kx6cf0251csxdryqgbvwfkm298yqjlxj-ruby2.4.3-lvmsync-3.3.2
/nix/store/kx6cf0251csxdryqgbvwfkm298yqjlxj-ruby2.4.3-lvmsync-3.3.2/lib/ruby/gems/2.4.0/gems/lvmsync-3.3.2/bin/lvmsync: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/hxjkqigagdz52vv64yyf8695q5bgrb2d-ruby-2.4.3/bin/ruby"
checking for references to /build in /nix/store/kx6cf0251csxdryqgbvwfkm298yqjlxj-ruby2.4.3-lvmsync-3.3.2...
building '/nix/store/5ylwy4nnkbnsc2zk4hd96ffrd2pn7ll8-lvmsync-3.3.2-gems.drv'...
created 20 symlinks in user environment
building '/nix/store/gq8ph7ydmpy1f9vv2glzakhnn0nq7w1h-lvmsync-3.3.2.drv'...
installing
/nix/store/sdcyvj4cmk2wh3r3acs6qdfskja9jqcz-lvmsync-3.3.2
```
