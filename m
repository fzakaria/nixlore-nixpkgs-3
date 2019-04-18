From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-headers: 1.1.101.0 -> 1.1.106
Date: Thu, 18 Apr 2019 08:41:07 +0000
Message-ID: <59727.c484409775@nixpkgs.nixlore.dev>
In-Reply-To: <59727@nixpkgs.nixlore.dev>
References: <59727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59727#issuecomment-484409775
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh: Updating the headers, without also updating `vulkan-loader` will [cause the assertion on the version](https://github.com/NixOS/nixpkgs/blob/fab6d810b5ac32f6d20fa2a77b97e8fbe0ffbd90/pkgs/development/libraries/vulkan-loader/default.nix#L8) to fail. I wonder what's the best way to prevent this in the future...
