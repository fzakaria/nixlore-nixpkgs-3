From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: default to enabling all plugins
Date: Wed, 29 Nov 2017 19:19:19 +0000
Message-ID: <32174.r79965552@nixpkgs.nixlore.dev>
In-Reply-To: <32174@nixpkgs.nixlore.dev>
References: <32174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32174#pullrequestreview-79965552
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
  /nix/store/mkx5m7c7gqq72rysr72m2wbzwivn3gzr-weechat-1.9.1-lua
  /nix/store/mmfmwl9l1jwqn7jipq1w4bvb66map61s-weechat-1.9.1-perl
copying path '/nix/store/bzgpzdahyd1vy4qk8was151ak2q488nd-weechat-1.9.1' from 'https://cache.nixos.org'...
copying path '/nix/store/85z4gz545cr64fvd35f9iyq2m3zsynys-weechat-1.9.1-guile' from 'https://cache.nixos.org'...
copying path '/nix/store/mkx5m7c7gqq72rysr72m2wbzwivn3gzr-weechat-1.9.1-lua' from 'https://cache.nixos.org'...
copying path '/nix/store/mmfmwl9l1jwqn7jipq1w4bvb66map61s-weechat-1.9.1-perl' from 'https://cache.nixos.org'...
copying path '/nix/store/2lflmxb5639wrd6833r7gj09vpds2zpk-weechat-1.9.1-python' from 'https://cache.nixos.org'...
copying path '/nix/store/bjgri29a142ln7dh4fribixqmirw2w7c-weechat-1.9.1-ruby' from 'https://cache.nixos.org'...
copying path '/nix/store/caw2hnkawb0f9hcfpfkmda0s2akpq7lk-weechat-1.9.1-tcl' from 'https://cache.nixos.org'...
error: a 'x86_64-darwin' is required to build '/nix/store/3wgs4dk1jfv27a497i7kkdyqk8abb0r5-weechat-plugins.drv', but I am a 'x86_64-linux'
```
