From: "mbrgm" <mbrgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab cache directory
Date: Thu, 16 Feb 2017 20:26:35 +0000
Message-ID: <19828.c280449281@nixpkgs.nixlore.dev>
In-Reply-To: <19828@nixpkgs.nixlore.dev>
References: <19828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19828#issuecomment-280449281
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem on current nixos-unstable.

The file gets touched in `/nix/store/w3gz7mvpfvpck1c85n03gw2vpc96fpx4-ruby2.3.3-sprockets-3.7.0/lib/ruby/gems/2.3.0/gems/sprockets-3.7.0/lib/sprockets/cache/file_store.rb:67`.

@fpletz Do you have an idea why this is not happening for your deployment?
