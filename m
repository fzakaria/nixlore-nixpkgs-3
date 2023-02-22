From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zswap: loading modules to late
Date: Wed, 22 Feb 2023 15:13:55 +0000
Message-ID: <44901.c1440233228@nixpkgs.nixlore.dev>
In-Reply-To: <44901@nixpkgs.nixlore.dev>
References: <44901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44901#issuecomment-1440233228
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically the same thing but using `preDeviceCommands` https://gitlab.com/lunik1/nix-config/-/blob/master/modules/system/zswap.nix
