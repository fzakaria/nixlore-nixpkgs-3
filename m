From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanagerapplet: default to withGnome
Date: Fri, 13 Dec 2019 23:10:52 +0000
Message-ID: <75583.c565644412@nixpkgs.nixlore.dev>
In-Reply-To: <75583@nixpkgs.nixlore.dev>
References: <75583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75583#issuecomment-565644412
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't get why eval didn't fail, we do `lib.optionalAttrs (config.allowAliases or true)` which is the same for `aliases.nix`.
