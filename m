From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Generalize building of Elixir interpreter
Date: Fri, 23 Jun 2017 00:52:27 +0000
Message-ID: <26716.c310540821@nixpkgs.nixlore.dev>
In-Reply-To: <26716@nixpkgs.nixlore.dev>
References: <26716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26716#issuecomment-310540821
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just did a rebase from master. Unfortunately I do not seem to have Elixir being built for different version of Erlang. `nix-shell -A beam.packages.erlangR18.elixir .` and `nix-shell -A beam.packages.erlangR19.elixir .` both seem to be using R18. Though, it does properly throw an error when you try `beam.packages.erlangR17.elixir`.
