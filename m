From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia : added nvidia-persistenced
Date: Thu, 09 Jan 2020 04:50:12 +0000
Message-ID: <77054.c572385232@nixpkgs.nixlore.dev>
In-Reply-To: <77054@nixpkgs.nixlore.dev>
References: <77054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77054#issuecomment-572385232
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This requires a module option and a `mkIf` that checks the enable option before writing the config.

Done changes to make this optional and default to `false`.
@CMCDragonkai @mdedetrich
