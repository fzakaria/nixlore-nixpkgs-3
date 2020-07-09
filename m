From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-provider-keycloak: init at 1.20.0
Date: Thu, 09 Jul 2020 10:02:07 +0000
Message-ID: <79418.c656034995@nixpkgs.nixlore.dev>
In-Reply-To: <79418@nixpkgs.nixlore.dev>
References: <79418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79418#issuecomment-656034995
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs a rebase, as a lot in `data.nix` has changed in the meantime.

Did you check if just adding it to `slugs` in `update-all`, and treating it like most other providers works?
