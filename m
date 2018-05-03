From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ruby: 2.3.6 -> 2.3.7, 2.4.3 -> 2.4.4, 2.5.0 -> 2.5.1
Date: Thu, 03 May 2018 16:45:45 +0000
Message-ID: <39928.c386360284@nixpkgs.nixlore.dev>
In-Reply-To: <39928@nixpkgs.nixlore.dev>
References: <39928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39928#issuecomment-386360284
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39928&attempt_id=8c660327-9606-4777-a953-1acdc7bf9668)

Attempted: ruby_2_3, ruby_2_4, ruby_2_5

Partial log (click to expand)
```
/nix/store/8w6pi3r039shvkn0sprwg88bqwyla7ri-ruby-2.5.1/lib/libruby.2.5.1.dylib: fixing dylib
/nix/store/8w6pi3r039shvkn0sprwg88bqwyla7ri-ruby-2.5.1/lib/libruby.2.5.1.dylib: fixing dylib
/nix/store/8w6pi3r039shvkn0sprwg88bqwyla7ri-ruby-2.5.1/lib/libruby.2.5.1.dylib: fixing dylib
/nix/store/8w6pi3r039shvkn0sprwg88bqwyla7ri-ruby-2.5.1/lib/libruby.2.5.1.dylib: fixing dylib
/nix/store/8w6pi3r039shvkn0sprwg88bqwyla7ri-ruby-2.5.1/lib/libruby.2.5.1.dylib: fixing dylib
/nix/store/8w6pi3r039shvkn0sprwg88bqwyla7ri-ruby-2.5.1/lib/libruby.2.5.1.dylib: fixing dylib
/nix/store/8w6pi3r039shvkn0sprwg88bqwyla7ri-ruby-2.5.1/lib/libruby.2.5.1.dylib: fixing dylib
/nix/store/8w6pi3r039shvkn0sprwg88bqwyla7ri-ruby-2.5.1/lib/libruby.2.5.1.dylib: fixing dylib
/nix/store/8w6pi3r039shvkn0sprwg88bqwyla7ri-ruby-2.5.1/lib/libruby.2.5.1.dylib: fixing dylib
error: build of '/nix/store/r44jywbmcjwvqf9b9z6ih5kd6pl1cdfi-ruby-2.4.4.drv', '/nix/store/y3w7x2hh7wa55fmhn4f2vcypbalan9mm-ruby-2.3.7.drv' failed
```
