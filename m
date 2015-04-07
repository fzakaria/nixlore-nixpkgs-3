From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Don't fail if the default value of an option for the manual cannot be evaluated.
Date: Tue, 07 Apr 2015 11:56:42 +0000
Message-ID: <6218.c90524392@nixpkgs.nixlore.dev>
In-Reply-To: <6218@nixpkgs.nixlore.dev>
References: <6218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6218#issuecomment-90524392
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambrop72 Maybe we should check if packages used are supported on particular nixos module and not build manual for it if it's not.
