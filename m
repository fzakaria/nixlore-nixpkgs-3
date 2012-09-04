From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install worked rails for nixos with ruby-1.9 from nixpkgs
Date: Tue, 04 Sep 2012 13:51:37 +0000
Message-ID: <120.c8263439@nixpkgs.nixlore.dev>
In-Reply-To: <120@nixpkgs.nixlore.dev>
References: <120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120#issuecomment-8263439
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, sorry, you'll also need to add ~/.nix-profile/lib/ruby/gems/1.9 to your GEM_PATH, and you might also need to have RUBYLIB=~/.nix-profile/lib and RUBYOPT=rubygems
