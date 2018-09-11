From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskjuggler: 3.5.0 -> 3.6.0
Date: Tue, 11 Sep 2018 08:04:09 +0000
Message-ID: <46504.c420184764@nixpkgs.nixlore.dev>
In-Reply-To: <46504@nixpkgs.nixlore.dev>
References: <46504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46504#issuecomment-420184764
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46504&attempt_id=9d43e00c-139a-4909-a66a-9470d092f646)

Attempted: taskjuggler

Partial log (click to expand)
```
/nix/store/4v2k7lvp1fyr0jh8z28a8pc6dah2c6z5-ruby2.5.1-taskjuggler-3.6.0/lib/ruby/gems/2.5.0/gems/taskjuggler-3.6.0/bin/tj3ss_sender: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/whp7b9fdn8z4iwn48w8fhlqjdnj1p9pl-ruby-2.5.1/bin/ruby"
/nix/store/4v2k7lvp1fyr0jh8z28a8pc6dah2c6z5-ruby2.5.1-taskjuggler-3.6.0/lib/ruby/gems/2.5.0/gems/taskjuggler-3.6.0/bin/tj3: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/whp7b9fdn8z4iwn48w8fhlqjdnj1p9pl-ruby-2.5.1/bin/ruby"
/nix/store/4v2k7lvp1fyr0jh8z28a8pc6dah2c6z5-ruby2.5.1-taskjuggler-3.6.0/lib/ruby/gems/2.5.0/gems/taskjuggler-3.6.0/bin/tj3client: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/whp7b9fdn8z4iwn48w8fhlqjdnj1p9pl-ruby-2.5.1/bin/ruby"
/nix/store/4v2k7lvp1fyr0jh8z28a8pc6dah2c6z5-ruby2.5.1-taskjuggler-3.6.0/lib/ruby/gems/2.5.0/gems/taskjuggler-3.6.0/bin/tj3webd: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/whp7b9fdn8z4iwn48w8fhlqjdnj1p9pl-ruby-2.5.1/bin/ruby"
/nix/store/4v2k7lvp1fyr0jh8z28a8pc6dah2c6z5-ruby2.5.1-taskjuggler-3.6.0/lib/ruby/gems/2.5.0/gems/taskjuggler-3.6.0/bin/tj3ts_receiver: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/whp7b9fdn8z4iwn48w8fhlqjdnj1p9pl-ruby-2.5.1/bin/ruby"
checking for references to /build in /nix/store/4v2k7lvp1fyr0jh8z28a8pc6dah2c6z5-ruby2.5.1-taskjuggler-3.6.0...
building '/nix/store/qq1y3k53k3gy0fjcdf8p54chs0b2v9d2-taskjuggler-3.6.0.drv'...
created 35 symlinks in user environment
building '/nix/store/inh7qycipal6awamc23finbl9hxc82nd-taskjuggler-3.6.0.drv'...
/nix/store/0i36jclaqxa1kpxgw4gwcnlrqlcc6v0y-taskjuggler-3.6.0
```
