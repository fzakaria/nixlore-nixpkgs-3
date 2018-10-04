From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Minor security backports for 18.03
Date: Thu, 04 Oct 2018 17:23:42 +0000
Message-ID: <47873.c427101824@nixpkgs.nixlore.dev>
In-Reply-To: <47873@nixpkgs.nixlore.dev>
References: <47873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47873#issuecomment-427101824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47873&attempt_id=a23e2765-1614-4f7e-ade8-a3f70715f2b3)

Attempted: gollum, jekyll

Partial log (click to expand)
```
  Bin dir: /nix/store/qdvspkkwgaa0rc7cvkc7kxc6329yv1l9-ruby2.4.4-jemoji-0.10.1/lib/ruby/gems/2.4.0/bin
  Gem home: /nix/store/qdvspkkwgaa0rc7cvkc7kxc6329yv1l9-ruby2.4.4-jemoji-0.10.1/lib/ruby/gems/2.4.0
Successfully installed jemoji-0.10.1
1 gem installed
post-installation fixup
patching script interpreter paths in /nix/store/qdvspkkwgaa0rc7cvkc7kxc6329yv1l9-ruby2.4.4-jemoji-0.10.1
building '/nix/store/h376348svbn3714ca5sxjxfq0shk065c-jekyll-3.7.4.drv'...
created 134 symlinks in user environment
/nix/store/m99vkqhkbycxc5fq5cgrm5cz5crzvf6q-gollum-4.1.4
/nix/store/iz8y58k6xm2gy0jxj668nmbd3xwidsns-jekyll-3.7.4
```
