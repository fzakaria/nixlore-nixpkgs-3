From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitaly: Cause ruby-cd to be wrapped so bundler will work
Date: Fri, 08 Jun 2018 23:14:07 +0000
Message-ID: <41566.c395916777@nixpkgs.nixlore.dev>
In-Reply-To: <41566@nixpkgs.nixlore.dev>
References: <41566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41566#issuecomment-395916777
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41566&attempt_id=1c92ec83-63d0-4798-882d-acd9169161a6)

Attempted: gitaly

Partial log (click to expand)
```
checking for references to /build in /nix/store/yqhk1b6qdy0xvs5qylynwncagc6x8ls8-gitaly-0.100.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/cvgga3qwa0nhblxd07vziif3297854yw-gitaly-0.100.0-ruby
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cvgga3qwa0nhblxd07vziif3297854yw-gitaly-0.100.0-ruby/lib  /nix/store/cvgga3qwa0nhblxd07vziif3297854yw-gitaly-0.100.0-ruby/bin
patching script interpreter paths in /nix/store/cvgga3qwa0nhblxd07vziif3297854yw-gitaly-0.100.0-ruby
/nix/store/cvgga3qwa0nhblxd07vziif3297854yw-gitaly-0.100.0-ruby/vendor/gitlab_git/lib/gitlab/git/support/format-git-cat-file-input: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/appd4jf93jn0pbycs3m54iayn3sib4gn-wrapped-ruby-gitaly-env/bin/ruby"
/nix/store/cvgga3qwa0nhblxd07vziif3297854yw-gitaly-0.100.0-ruby/bin/ruby-cd: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/appd4jf93jn0pbycs3m54iayn3sib4gn-wrapped-ruby-gitaly-env/bin/ruby"
/nix/store/cvgga3qwa0nhblxd07vziif3297854yw-gitaly-0.100.0-ruby/bin/gitaly-ruby: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/appd4jf93jn0pbycs3m54iayn3sib4gn-wrapped-ruby-gitaly-env/bin/ruby"
checking for references to /build in /nix/store/cvgga3qwa0nhblxd07vziif3297854yw-gitaly-0.100.0-ruby...
/nix/store/q9mfgs0m7dwsbswagw2wbjzsscappmb9-gitaly-0.100.0-bin
```
