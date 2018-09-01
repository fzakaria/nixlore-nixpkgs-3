From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cocoapods: 1.5.0 -> 1.5.3
Date: Sat, 01 Sep 2018 00:38:58 +0000
Message-ID: <45842.c417820194@nixpkgs.nixlore.dev>
In-Reply-To: <45842@nixpkgs.nixlore.dev>
References: <45842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45842#issuecomment-417820194
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45842&attempt_id=94798e63-2427-42a5-be8e-26586f078516)

Attempted: cocoapods

Partial log (click to expand)
```
  Gem home: /nix/store/vcbq3s2j8v60j3z76pyicrsz10hynwsb-ruby2.4.4-cocoapods-1.5.3/lib/ruby/gems/2.4.0
Successfully installed cocoapods-1.5.3
1 gem installed
post-installation fixup
patching script interpreter paths in /nix/store/vcbq3s2j8v60j3z76pyicrsz10hynwsb-ruby2.4.4-cocoapods-1.5.3
/nix/store/vcbq3s2j8v60j3z76pyicrsz10hynwsb-ruby2.4.4-cocoapods-1.5.3/lib/ruby/gems/2.4.0/gems/cocoapods-1.5.3/bin/pod: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/l6w0hkgwf9ry57sqcbq2avs62ggy6ws7-ruby-2.4.4/bin/ruby"
/nix/store/vcbq3s2j8v60j3z76pyicrsz10hynwsb-ruby2.4.4-cocoapods-1.5.3/lib/ruby/gems/2.4.0/gems/cocoapods-1.5.3/bin/sandbox-pod: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/l6w0hkgwf9ry57sqcbq2avs62ggy6ws7-ruby-2.4.4/bin/ruby"
building '/nix/store/rq83w26fjvlid9srlhsijkzpgjy3hp7l-cocoapods-1.5.3.drv'...
created 96 symlinks in user environment
/nix/store/3ndq987sclmdyl8mrh705aypwjgq3rax-cocoapods-1.5.3
```
