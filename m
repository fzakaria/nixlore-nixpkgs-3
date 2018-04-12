From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asciidoctor: 1.5.6.1 -> 1.5.6.2, also add mathematical and coderay
Date: Thu, 12 Apr 2018 12:39:45 +0000
Message-ID: <38640.c380790621@nixpkgs.nixlore.dev>
In-Reply-To: <38640@nixpkgs.nixlore.dev>
References: <38640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38640#issuecomment-380790621
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38640&attempt_id=aba6138b-74e3-4ec2-8e78-a2cda480330f)

Attempted: asciidoctor

Partial log (click to expand)
```
1 gem installed
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/shj04hwqd4ai7j15i5gg42mbk5wq2c7j-ruby2.4.3-asciidoctor-bespoke-1.0.0.alpha.1
patching script interpreter paths in /nix/store/shj04hwqd4ai7j15i5gg42mbk5wq2c7j-ruby2.4.3-asciidoctor-bespoke-1.0.0.alpha.1
/nix/store/shj04hwqd4ai7j15i5gg42mbk5wq2c7j-ruby2.4.3-asciidoctor-bespoke-1.0.0.alpha.1/lib/ruby/gems/2.4.0/gems/asciidoctor-bespoke-1.0.0.alpha.1/bin/asciidoctor-bespoke: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/bn1g8vrxx1sxkx641xxsdhk8sjbf71rk-ruby-2.4.3/bin/ruby"
checking for references to /tmp/nix-build-ruby2.4.3-asciidoctor-bespoke-1.0.0.alpha.1.drv-0 in /nix/store/shj04hwqd4ai7j15i5gg42mbk5wq2c7j-ruby2.4.3-asciidoctor-bespoke-1.0.0.alpha.1...
building path(s) ‘/nix/store/zlzclipbs9zhk8wbyz06v9b6g8i80bsk-asciidoctor-1.5.6.2’
created 149 symlinks in user environment
building path(s) ‘/nix/store/158aqwxd4vpwmvbkhj3wajp6hm5gqlmz-asciidoctor-1.5.6.2’
/nix/store/158aqwxd4vpwmvbkhj3wajp6hm5gqlmz-asciidoctor-1.5.6.2
```
