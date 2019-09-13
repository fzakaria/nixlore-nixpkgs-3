From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Introduce environment.profileRelativeSessionVariables
Date: Fri, 13 Sep 2019 14:49:43 +0000
Message-ID: <68492.c531267778@nixpkgs.nixlore.dev>
In-Reply-To: <68492@nixpkgs.nixlore.dev>
References: <68492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68492#issuecomment-531267778
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently have it setup for `environment.variables` to always have whatever is set in `config.environment.sessionVariables`.
https://github.com/NixOS/nixpkgs/blob/f595f28d5563284b3418ff83e0f8d3fe5b88472e/nixos/modules/config/shells-environment.nix#L158

Should we do the same for `environment.profileRelativeEnvVars` and only set `environment.profileRelativeSessionVariables` everywhere?
