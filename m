From: "paulrbr-fl" <paulrbr-fl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support Bundler 2.0 gemfile names 'gems.rb' and 'gems.locked'
Date: Wed, 03 Jun 2020 07:24:40 +0000
Message-ID: <61590.c638011122@nixpkgs.nixlore.dev>
In-Reply-To: <61590@nixpkgs.nixlore.dev>
References: <61590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61590#issuecomment-638011122
X-GitHub-Login: paulrbr-fl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still an [ongoing issue](https://github.com/NixOS/nixpkgs/blob/106d0920d9d511268b435adcc06697f8c38a86e5/pkgs/development/ruby-modules/bundled-common/functions.nix#L17-L23). By default `bundlerEnv` will not understand the new `gems.rb` and `gems.lock` files (new since bundle v2+)
