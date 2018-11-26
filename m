From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [18.09] Gitlab 11.5.0
Date: Mon, 26 Nov 2018 18:32:20 +0000
Message-ID: <51072.c441747178@nixpkgs.nixlore.dev>
In-Reply-To: <51072@nixpkgs.nixlore.dev>
References: <51072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51072#issuecomment-441747178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51072&attempt_id=49921f12-037e-469b-90be-4ea4d46e58df)

Attempted: gitaly, gitlab, gitlab-shell, gitlab-workhorse

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xvs7w29fdqdgildph9vjadsz23wyvr3b-gitaly-0.129.0-ruby/lib  /nix/store/xvs7w29fdqdgildph9vjadsz23wyvr3b-gitaly-0.129.0-ruby/bin
patching script interpreter paths in /nix/store/xvs7w29fdqdgildph9vjadsz23wyvr3b-gitaly-0.129.0-ruby
/nix/store/xvs7w29fdqdgildph9vjadsz23wyvr3b-gitaly-0.129.0-ruby/bin/gitaly-ruby: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/3881yrlln39nc5901pljfnnvy8bzkpmi-wrapped-ruby-gitaly-env/bin/ruby"
/nix/store/xvs7w29fdqdgildph9vjadsz23wyvr3b-gitaly-0.129.0-ruby/bin/ruby-cd: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/3881yrlln39nc5901pljfnnvy8bzkpmi-wrapped-ruby-gitaly-env/bin/ruby"
checking for references to /build in /nix/store/xvs7w29fdqdgildph9vjadsz23wyvr3b-gitaly-0.129.0-ruby...
/nix/store/6hpw47iv6rd1nyl7liz34mzmvlmjxsn3-gitaly-0.129.0-bin
/nix/store/h0anwpwr87z5gavrckn1qw7wcz616vzw-gitlab-11.5.0
/nix/store/jj34q9wf8h3kz79vxk5m2wdiggj9il3c-gitlab-shell-8.4.1
/nix/store/28g0fi3774ni58b8973brmqk2vbw2y7c-gitlab-workhorse-7.1.0
```
