From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mutable users issue
Date: Wed, 04 Jun 2014 06:38:58 +0000
Message-ID: <2821.c45056197@nixpkgs.nixlore.dev>
In-Reply-To: <2821@nixpkgs.nixlore.dev>
References: <2821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2821#issuecomment-45056197
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How would you recreate an identical system from just its configuration.nix in that case? When mutableUsers is true, the uids and gids depend not on the configuration, but on the order the users have been added to the system. The same would be true with your suggested functionality.
