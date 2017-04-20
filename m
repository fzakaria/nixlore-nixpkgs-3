From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libiconv: 1.14 -> 1.15
Date: Thu, 20 Apr 2017 17:44:14 +0000
Message-ID: <25044.c295829637@nixpkgs.nixlore.dev>
In-Reply-To: <25044@nixpkgs.nixlore.dev>
References: <25044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25044#issuecomment-295829637
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This expression isn't used for [libiconv by default](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L8578-L8584), should be fine for rebuilds.
