From: "eonpatapon" <eonpatapon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-provider-keycloak: init at 1.20.0
Date: Sat, 08 Aug 2020 14:53:57 +0000
Message-ID: <79418.c670938081@nixpkgs.nixlore.dev>
In-Reply-To: <79418@nixpkgs.nixlore.dev>
References: <79418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79418#issuecomment-670938081
X-GitHub-Login: eonpatapon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli rebased and used the latest version

It can't be added to `data.nix` as the repo doesn't contain it's dependencies like the others. Also it's using go modules.
