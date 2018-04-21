From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cocoapods: init at 1.3.1
Date: Sat, 21 Apr 2018 19:36:03 +0000
Message-ID: <32583.c383323966@nixpkgs.nixlore.dev>
In-Reply-To: <32583@nixpkgs.nixlore.dev>
References: <32583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32583#issuecomment-383323966
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.32583&attempt_id=25a13d8c-971d-46d6-8948-9d0ccaf3909e)

Attempted: cocoapods

Partial log (click to expand)
```
  Gem home: /nix/store/1kbsiggc30bfpkpcy64yq8sa8sariagl-ruby2.4.3-cocoapods-1.3.1/lib/ruby/gems/2.4.0
Successfully installed cocoapods-1.3.1
1 gem installed
post-installation fixup
patching script interpreter paths in /nix/store/1kbsiggc30bfpkpcy64yq8sa8sariagl-ruby2.4.3-cocoapods-1.3.1
/nix/store/1kbsiggc30bfpkpcy64yq8sa8sariagl-ruby2.4.3-cocoapods-1.3.1/lib/ruby/gems/2.4.0/gems/cocoapods-1.3.1/bin/pod: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/ypvvh2vg68ybgr988x0pjdxvj8ih0vb5-ruby-2.4.3/bin/ruby"
/nix/store/1kbsiggc30bfpkpcy64yq8sa8sariagl-ruby2.4.3-cocoapods-1.3.1/lib/ruby/gems/2.4.0/gems/cocoapods-1.3.1/bin/sandbox-pod: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/ypvvh2vg68ybgr988x0pjdxvj8ih0vb5-ruby-2.4.3/bin/ruby"
building '/nix/store/6rmdc6gf34a1xwsxzm37z4zjn15yff46-cocoapods-1.3.1.drv'...
created 93 symlinks in user environment
/nix/store/0h0py85raksg5bxfx0p75snscfr357df-cocoapods-1.3.1
```
