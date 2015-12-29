From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Better Ruby/Bundler infrastructure
Date: Tue, 29 Dec 2015 22:10:25 +0000
Message-ID: <8612.c167888400@nixpkgs.nixlore.dev>
In-Reply-To: <8612@nixpkgs.nixlore.dev>
References: <8612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8612#issuecomment-167888400
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, nixos is getting better every day.

For the mini bundler, it makes me thing of `bundle install --standalone` which generates a `bundler/setup.rb` ruby file that just adds all the gems to the $LOAD_PATH when loaded. Most apps just require that file on top so all you have to do is invoke the app with `ruby -I$APP_ROOT/bundle` and everything works as usual. Obviously rails thinks it knows better and requires the whole bundler shebang so that's another story.
