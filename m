From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aspell cannot find installed dictionaries when using nix-shell
Date: Fri, 30 Jul 2021 11:02:10 +0000
Message-ID: <34308.c889816740@nixpkgs.nixlore.dev>
In-Reply-To: <34308@nixpkgs.nixlore.dev>
References: <34308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34308#issuecomment-889816740
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest I'm in favor of closing this as "wontfix; works as intended". We have `aspellWithDicts`, this is the same mechanism we have for Python (`python3.withPackages`) and I wouldn't consider that a bug either.
