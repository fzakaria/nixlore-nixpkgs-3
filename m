From: "ryanartecona" <ryanartecona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: add darwin support
Date: Wed, 12 Oct 2016 21:58:52 +0000
Message-ID: <19402.c253352206@nixpkgs.nixlore.dev>
In-Reply-To: <19402@nixpkgs.nixlore.dev>
References: <19402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19402#issuecomment-253352206
X-GitHub-Login: ryanartecona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 Weird. Ok, if I look in `result/embedded/gems/gems/vagrant-1.8.6/lib/vagrant/pre-rubygems.rb` on line 19 (from your pasted error) on my machine, it's a line with `require_relative "bundler"`. Can you verify the file `result/embedded/gems/gems/vagrant-1.8.6/lib/vagrant/bundler.rb` exists for you?
