From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: add darwin support
Date: Wed, 12 Oct 2016 02:35:32 +0000
Message-ID: <19402.c253102948@nixpkgs.nixlore.dev>
In-Reply-To: <19402@nixpkgs.nixlore.dev>
References: <19402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19402#issuecomment-253102948
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7, does this file exist 
`/nix/store/hpyq4ir3gx8krr6pnmdxjnd293w2fvxk-vagrant-1.8.6/embedded/gems/gems/vagrant-share-1.1.5/lib/vagrant/pre-rubygems.rb` ?

My guess is that line 6 in the gist has something to do with it (bad gempath).
