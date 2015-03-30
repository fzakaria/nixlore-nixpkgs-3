From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: prosody service - rename 'enabled' to 'enable'
Date: Mon, 30 Mar 2015 11:39:36 +0000
Message-ID: <7032.c87641471@nixpkgs.nixlore.dev>
In-Reply-To: <7032@nixpkgs.nixlore.dev>
References: <7032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7032#issuecomment-87641471
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman @flosse: This breaks eval: `error: The option`services.prosody.virtualHosts' in `/home/ielectric/dev/nixpkgs/nixos/modules/services/networking/prosody.nix' is a prefix of options in`/home/ielectric/dev/nixpkgs/nixos/modules/rename.nix'.
`
