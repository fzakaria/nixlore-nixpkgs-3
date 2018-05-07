From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updating dependencies of neovim
Date: Mon, 07 May 2018 04:22:00 +0000
Message-ID: <39696.c386953719@nixpkgs.nixlore.dev>
In-Reply-To: <39696@nixpkgs.nixlore.dev>
References: <39696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39696#issuecomment-386953719
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39696&attempt_id=7ac22434-5ce8-4b6a-9fb4-279bf6fecefb)

Attempted: neovim

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/yg7kkipqb03ccwg0zgs9jcq7xziwf8cg-ruby2.4.4-neovim-0.7.0
/nix/store/yg7kkipqb03ccwg0zgs9jcq7xziwf8cg-ruby2.4.4-neovim-0.7.0/lib/ruby/gems/2.4.0/gems/neovim-0.7.0/bin/neovim-ruby-host: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/kvhi4g2m2q9qwrq5s62a1jacr8cmk91c-ruby-2.4.4/bin/ruby"
/nix/store/yg7kkipqb03ccwg0zgs9jcq7xziwf8cg-ruby2.4.4-neovim-0.7.0/lib/ruby/gems/2.4.0/gems/neovim-0.7.0/script/dump_api: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/kvhi4g2m2q9qwrq5s62a1jacr8cmk91c-ruby-2.4.4/bin/ruby"
/nix/store/yg7kkipqb03ccwg0zgs9jcq7xziwf8cg-ruby2.4.4-neovim-0.7.0/lib/ruby/gems/2.4.0/gems/neovim-0.7.0/script/generate_docs: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/kvhi4g2m2q9qwrq5s62a1jacr8cmk91c-ruby-2.4.4/bin/ruby"
/nix/store/yg7kkipqb03ccwg0zgs9jcq7xziwf8cg-ruby2.4.4-neovim-0.7.0/lib/ruby/gems/2.4.0/gems/neovim-0.7.0/script/j2mp: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/kvhi4g2m2q9qwrq5s62a1jacr8cmk91c-ruby-2.4.4/bin/ruby"
/nix/store/yg7kkipqb03ccwg0zgs9jcq7xziwf8cg-ruby2.4.4-neovim-0.7.0/lib/ruby/gems/2.4.0/gems/neovim-0.7.0/script/mp2j: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/kvhi4g2m2q9qwrq5s62a1jacr8cmk91c-ruby-2.4.4/bin/ruby"
building '/nix/store/2jzlgn2yaa19lk3xpp51087fbl4nxhl4-neovim-ruby-env.drv'...
created 16 symlinks in user environment
building '/nix/store/dlkjlp6a08c938b1fdhpwi0fdxb75c7g-neovim.drv'...
/nix/store/zw2dxrd6zvjc8x5jkhhb4xhns58a3f3c-neovim
```
