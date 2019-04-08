From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cassandra 3.11.3 -> 3.11.4
Date: Mon, 08 Apr 2019 10:53:00 +0000
Message-ID: <58025.c480783211@nixpkgs.nixlore.dev>
In-Reply-To: <58025@nixpkgs.nixlore.dev>
References: <58025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58025#issuecomment-480783211
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Looks like the only file in the nixos/tests directory contains cassandra is nixos/tests/cassandra.nix. I tried to search cassandra with `git grep cassandra $(git rev-list --all -- nixos/tests/) -- nixos/tests/ | awk -F: '{print $2}' | sort | uniq`.
