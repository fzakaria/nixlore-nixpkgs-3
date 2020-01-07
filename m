From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia : added nvidia-persistenced
Date: Tue, 07 Jan 2020 07:09:02 +0000
Message-ID: <77054.c571464832@nixpkgs.nixlore.dev>
In-Reply-To: <77054@nixpkgs.nixlore.dev>
References: <77054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77054#issuecomment-571464832
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This requires a module option and a `mkIf` that checks the enable option before writing the config.
