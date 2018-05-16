From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sass: 3.4.22 -> 3.5.6
Date: Wed, 16 May 2018 06:51:21 +0000
Message-ID: <40429.c389413753@nixpkgs.nixlore.dev>
In-Reply-To: <40429@nixpkgs.nixlore.dev>
References: <40429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40429#issuecomment-389413753
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40429&attempt_id=69491a0a-00c6-454e-8739-3c4e76cf763c)

Attempted: sass

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/jyc9vwmy0c0zspp1q09idx6qh9m2qny0-ruby2.4.4-sass-3.5.6
/nix/store/jyc9vwmy0c0zspp1q09idx6qh9m2qny0-ruby2.4.4-sass-3.5.6/lib/ruby/gems/2.4.0/gems/sass-3.5.6/extra/sass-spec-ref.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash -e"
/nix/store/jyc9vwmy0c0zspp1q09idx6qh9m2qny0-ruby2.4.4-sass-3.5.6/lib/ruby/gems/2.4.0/gems/sass-3.5.6/bin/scss: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/55rxfmkkw672kfwwpk6c26vbk4pmdsji-ruby-2.4.4/bin/ruby"
/nix/store/jyc9vwmy0c0zspp1q09idx6qh9m2qny0-ruby2.4.4-sass-3.5.6/lib/ruby/gems/2.4.0/gems/sass-3.5.6/bin/sass-convert: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/55rxfmkkw672kfwwpk6c26vbk4pmdsji-ruby-2.4.4/bin/ruby"
/nix/store/jyc9vwmy0c0zspp1q09idx6qh9m2qny0-ruby2.4.4-sass-3.5.6/lib/ruby/gems/2.4.0/gems/sass-3.5.6/bin/sass: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/55rxfmkkw672kfwwpk6c26vbk4pmdsji-ruby-2.4.4/bin/ruby"
checking for references to /build in /nix/store/jyc9vwmy0c0zspp1q09idx6qh9m2qny0-ruby2.4.4-sass-3.5.6...
building '/nix/store/950pm0halgnk009y1wnj2xdjh7l0d18d-sass-3.5.6.drv'...
created 24 symlinks in user environment
building '/nix/store/61aflppxiwga3m5357jqbszzyi75zxjk-sass-3.5.6.drv'...
/nix/store/j5w1zhwcgp3dnk00yi0rwvq8ykd4ph69-sass-3.5.6
```
