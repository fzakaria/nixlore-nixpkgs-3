From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make nix-modules available when defining user environments.
Date: Tue, 14 Oct 2014 07:20:29 +0000
Message-ID: <4493.c58999673@nixpkgs.nixlore.dev>
In-Reply-To: <4493@nixpkgs.nixlore.dev>
References: <4493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4493#issuecomment-58999673
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iyzsong, the final goal is to have a declarative user environment, like also mentioned in the issue that you linked (https://github.com/NixOS/nixpkgs/issues/3990). However, "~/.nixpkgs/config.nix" is just about packages, and the overrides done in "~/.nixpkgs/config.nix" can already now be absorbed in "~/.nixuser/configuration.nix" under an attribute nixpkgs.config, exactly like in "/etc/nixos/configuration.nix". Just give it a try. :)

@edwtjo, I haven't tried what you suggested, so I don't know if it works, but even if it would, I still think it is not very convenient to use.
