From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Wine: add several dependencies
Date: Tue, 07 Apr 2015 10:43:20 +0000
Message-ID: <7234.c90503868@nixpkgs.nixlore.dev>
In-Reply-To: <7234@nixpkgs.nixlore.dev>
References: <7234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7234#issuecomment-90503868
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, it looks like in `overrideDerivations` `nativeBuildInputs` and `buildInputs` roles are reversed (see `wineStaging` derivation). Strange! Any ideas, anyone?
