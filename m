From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastlane: 2.91.0 -> 2.105.2
Date: Wed, 10 Oct 2018 20:53:00 +0000
Message-ID: <48085.c428727682@nixpkgs.nixlore.dev>
In-Reply-To: <48085@nixpkgs.nixlore.dev>
References: <48085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48085#issuecomment-428727682
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48085&attempt_id=3313b7a5-f0df-4de7-9054-29c2a8cbbdfa)

Attempted: fastlane

Partial log (click to expand)
```
post-installation fixup
patching script interpreter paths in /nix/store/w56vw2k1bpxvpgdvj6p2afgi57zs9s3k-ruby2.5.1-fastlane-2.105.2
/nix/store/w56vw2k1bpxvpgdvj6p2afgi57zs9s3k-ruby2.5.1-fastlane-2.105.2/lib/ruby/gems/2.5.0/gems/fastlane-2.105.2/bin/bin-proxy: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/mvzj2hwmzd67h8yxjmqgjjkn2zp1vz81-ruby-2.5.1/bin/ruby"
/nix/store/w56vw2k1bpxvpgdvj6p2afgi57zs9s3k-ruby2.5.1-fastlane-2.105.2/lib/ruby/gems/2.5.0/gems/fastlane-2.105.2/bin/fastlane: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/mvzj2hwmzd67h8yxjmqgjjkn2zp1vz81-ruby-2.5.1/bin/ruby"
/nix/store/w56vw2k1bpxvpgdvj6p2afgi57zs9s3k-ruby2.5.1-fastlane-2.105.2/lib/ruby/gems/2.5.0/gems/fastlane-2.105.2/fastlane/lib/assets/completions/completion.bash: interpreter directive changed from "/bin/bash" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/bash"
/nix/store/w56vw2k1bpxvpgdvj6p2afgi57zs9s3k-ruby2.5.1-fastlane-2.105.2/lib/ruby/gems/2.5.0/gems/fastlane-2.105.2/gym/lib/assets/wrap_xcodebuild/xcbuild-safe.sh: interpreter directive changed from "/bin/bash" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/bash"
/nix/store/w56vw2k1bpxvpgdvj6p2afgi57zs9s3k-ruby2.5.1-fastlane-2.105.2/lib/ruby/gems/2.5.0/gems/fastlane-2.105.2/sigh/lib/assets/resign.sh: interpreter directive changed from "/bin/bash" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/bash"
building '/nix/store/5whs8r92ylprdsaxird4w4p9g9jnmg8q-fastlane-2.105.2.drv'...
created 198 symlinks in user environment
/nix/store/vyc675z6rv7jm1lqp6qn7z2iclqgz4bb-fastlane-2.105.2
```
