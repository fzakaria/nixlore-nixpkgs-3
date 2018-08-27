From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solargraph: 0.23.6 -> 0.25.1
Date: Mon, 27 Aug 2018 07:27:09 +0000
Message-ID: <45665.c416139538@nixpkgs.nixlore.dev>
In-Reply-To: <45665@nixpkgs.nixlore.dev>
References: <45665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45665#issuecomment-416139538
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45665&attempt_id=dc645aaf-bf76-4182-b1fd-f9b8ee1ba237)

Attempted: solargraph

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sjnmh79zh4g6ck28xh4dp0qlgx7m7azq-ruby2.4.4-solargraph-0.25.1
patching script interpreter paths in /nix/store/sjnmh79zh4g6ck28xh4dp0qlgx7m7azq-ruby2.4.4-solargraph-0.25.1
/nix/store/sjnmh79zh4g6ck28xh4dp0qlgx7m7azq-ruby2.4.4-solargraph-0.25.1/lib/ruby/gems/2.4.0/gems/solargraph-0.25.1/bin/solargraph: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/jbl3mi7g157d2fs53d962ncl130c77c4-ruby-2.4.4/bin/ruby"
/nix/store/sjnmh79zh4g6ck28xh4dp0qlgx7m7azq-ruby2.4.4-solargraph-0.25.1/lib/ruby/gems/2.4.0/gems/solargraph-0.25.1/bin/solargraph-runtime: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/jbl3mi7g157d2fs53d962ncl130c77c4-ruby-2.4.4/bin/ruby"
checking for references to /build in /nix/store/sjnmh79zh4g6ck28xh4dp0qlgx7m7azq-ruby2.4.4-solargraph-0.25.1...
building '/nix/store/8jslw15kgygp936kg5x8yh59xdw9zgnj-solargraph-0.25.1.drv'...
created 83 symlinks in user environment
building '/nix/store/wnyr9gm7xns6rg7ji62qqivwmaynjgx0-solargraph-0.25.1.drv'...
/nix/store/wbdbzzw05b39sk5rz93k8dbx81rz44j4-solargraph-0.25.1
```
