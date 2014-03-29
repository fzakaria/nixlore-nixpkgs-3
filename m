From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add grsecurity module (RFC)
Date: Sat, 29 Mar 2014 04:09:51 +0000
Message-ID: <1875.c38986354@nixpkgs.nixlore.dev>
In-Reply-To: <1875@nixpkgs.nixlore.dev>
References: <1875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1875#issuecomment-38986354
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any way we can hook into `<nixpkgs/pkgs/os-specific/linux/kernel/manual-config.nix>` (which really needs to be renamed) to allow minimal kernel configuration and possibly more options besides `3.13` and `3.2`?
