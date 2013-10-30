From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add support for multiple licenses
Date: Wed, 30 Oct 2013 09:58:35 +0000
Message-ID: <1150.c27376614@nixpkgs.nixlore.dev>
In-Reply-To: <1150@nixpkgs.nixlore.dev>
References: <1150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1150#issuecomment-27376614
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgs/os-specific/linux/lttng-modules/default.nix:    license = with licenses; [ lgpl21 gpl2 ];
