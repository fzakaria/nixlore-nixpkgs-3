From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CPU frequency is always pushed at max on NixOS
Date: Sat, 22 Oct 2016 16:24:46 +0000
Message-ID: <19757.c255538009@nixpkgs.nixlore.dev>
In-Reply-To: <19757@nixpkgs.nixlore.dev>
References: <19757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19757#issuecomment-255538009
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I believe it should be either ondemand or powersave (for recent Intel CPUs) https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/power-management.nix#L72
But setting to powersave is still not fixed, that's why I got performance.
