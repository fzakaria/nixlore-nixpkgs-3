From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitaly: Cause ruby-cd to be wrapped so bundler will work
Date: Fri, 08 Jun 2018 23:06:31 +0000
Message-ID: <41566.c395915740@nixpkgs.nixlore.dev>
In-Reply-To: <41566@nixpkgs.nixlore.dev>
References: <41566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41566#issuecomment-395915740
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41566&attempt_id=0db511ca-079e-43b1-9f46-27d9fbf6118f)

Attempted: gitaly

Partial log (click to expand)
```
checking for references to /build in /nix/store/lcp9qd2l9n6y02rdcc8z42hsxkrxg4xq-gitaly-0.100.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/m05ghih1n8yzbbmcmc098hw32gl5wslv-gitaly-0.100.0-ruby
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m05ghih1n8yzbbmcmc098hw32gl5wslv-gitaly-0.100.0-ruby/lib  /nix/store/m05ghih1n8yzbbmcmc098hw32gl5wslv-gitaly-0.100.0-ruby/bin
patching script interpreter paths in /nix/store/m05ghih1n8yzbbmcmc098hw32gl5wslv-gitaly-0.100.0-ruby
/nix/store/m05ghih1n8yzbbmcmc098hw32gl5wslv-gitaly-0.100.0-ruby/bin/gitaly-ruby: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/yvahpqzchzvznic694fbh1g09p10vib1-wrapped-ruby-gitaly-env/bin/ruby"
/nix/store/m05ghih1n8yzbbmcmc098hw32gl5wslv-gitaly-0.100.0-ruby/bin/ruby-cd: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/yvahpqzchzvznic694fbh1g09p10vib1-wrapped-ruby-gitaly-env/bin/ruby"
/nix/store/m05ghih1n8yzbbmcmc098hw32gl5wslv-gitaly-0.100.0-ruby/vendor/gitlab_git/lib/gitlab/git/support/format-git-cat-file-input: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/yvahpqzchzvznic694fbh1g09p10vib1-wrapped-ruby-gitaly-env/bin/ruby"
checking for references to /build in /nix/store/m05ghih1n8yzbbmcmc098hw32gl5wslv-gitaly-0.100.0-ruby...
/nix/store/kdaiap4gx8ys3qxp265bp09sfzdrrhzv-gitaly-0.100.0-bin
```
