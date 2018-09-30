From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-gitignore: init at v3.0.0
Date: Sun, 30 Sep 2018 02:19:11 +0000
Message-ID: <46112.c425688535@nixpkgs.nixlore.dev>
In-Reply-To: <46112@nixpkgs.nixlore.dev>
References: <46112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46112#issuecomment-425688535
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very useful. There is often a nice match between what should be ignored by source control and some of the cruft in a directory. This prevents superfluous rebuilds, just because "result" changed. I've been using this for several months.
