From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: http -> https sources
Date: Thu, 28 Jun 2018 18:00:46 +0000
Message-ID: <42676.c401121939@nixpkgs.nixlore.dev>
In-Reply-To: <42676@nixpkgs.nixlore.dev>
References: <42676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42676#issuecomment-401121939
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A stdenv --option substitute false --check` built without problems. Not sure if that actually recursively does the build though, I think it does.

I resolved the conflicts as well now.
