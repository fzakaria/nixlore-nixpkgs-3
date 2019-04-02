From: "zetavg" <zetavg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruby on Rails on NixOS
Date: Tue, 02 Apr 2019 18:29:35 +0000
Message-ID: <45980.c479135515@nixpkgs.nixlore.dev>
In-Reply-To: <45980@nixpkgs.nixlore.dev>
References: <45980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45980#issuecomment-479135515
X-GitHub-Login: zetavg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd just created a ["hello world" Rails app](https://github.com/zetavg/rails-nix-sample), which uses the `buildRailsApp` defined [here](https://github.com/zetavg/nix-packages/blob/master/pkgs/development/ruby/rails-app/default.nix).

That [`buildRailsApp`](https://github.com/zetavg/nix-packages/blob/master/pkgs/development/ruby/rails-app/default.nix) isn't complete and may lack lots of stuff such as Active Record support, but I'm interested in fulfilling those features if someone needs it, or on the next time I've started working on a Rails project.
