From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: fix smtp setting
Date: Wed, 14 Nov 2018 18:15:50 +0000
Message-ID: <50356.c438763540@nixpkgs.nixlore.dev>
In-Reply-To: <50356@nixpkgs.nixlore.dev>
References: <50356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50356#issuecomment-438763540
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50356&attempt_id=7f49b578-2272-4fa0-82e5-7fb49c02bc80)

Attempted: gitlab

Partial log (click to expand)
```
copying path '/nix/store/z459q9p7yd3n35nvly2g788qhdgn9jap-ruby2.5.3-rspec_profiling-0.0.5' from 'https://cache.nixos.org'...
copying path '/nix/store/dq4xfxzh50p9arw19bwvpa4hffpdixqw-ruby2.5.3-warden-1.2.7' from 'https://cache.nixos.org'...
copying path '/nix/store/7awdys3a0hzxybn769pzk1zqkw2abxnh-ruby2.5.3-webpack-rails-0.9.11' from 'https://cache.nixos.org'...
copying path '/nix/store/ffa7qr700dwpk22kl0bwcyqp627kip21-ruby2.5.3-devise-4.4.3' from 'https://cache.nixos.org'...
copying path '/nix/store/mrrp9kr13jxv11sy105pndqb21hybg16-ruby2.5.3-devise-two-factor-3.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/gjbz4fdrwhjvwf963vga5jnxa0ckdmza-gitlab-env-11.4.4' from 'https://cache.nixos.org'...
cannot link '/nix/store/.links/0fabijz3i86js5dxmrj6ijk8np0pc94kqh8b3wizahyfv8d5hz5k' to '/nix/store/gjbz4fdrwhjvwf963vga5jnxa0ckdmza-gitlab-env-11.4.4/lib/ruby/gems/2.5.0/cache/grape-path-helpers-1.0.6.gem': No space left on device
copying path '/nix/store/8fz6pq5yfqsd3n1ng7jwjx93r534p8y0-wrapped-ruby-gitlab-env-11.4.4' from 'https://cache.nixos.org'...
copying path '/nix/store/pzwxys37crpv01hc62kv3q8fwa2n0kf4-gitlab-11.4.4' from 'https://cache.nixos.org'...
/nix/store/pzwxys37crpv01hc62kv3q8fwa2n0kf4-gitlab-11.4.4
```
