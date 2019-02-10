From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Suggestion] State of the Erlang ecosystem in NixOS
Date: Sun, 10 Feb 2019 16:08:04 +0000
Message-ID: <53834.c462146946@nixpkgs.nixlore.dev>
In-Reply-To: <53834@nixpkgs.nixlore.dev>
References: <53834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53834#issuecomment-462146946
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have started [ankhers/rebar32nix](https://github.com/ankhers/rebar32nix) which will be the escript to parse rebar3's lock file and generate a nix file for your project. I have also split out the actual building of the nix expression to [ankhers/beam2nix](https://github.com/ankhers/beam2nix) so that there is a common library that can be taken advantage of when I build the equivalent for Elixir.
