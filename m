From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make pkgs.nixos and pkgs.nixosTest pure wrt NIXOS_EXTRA_MODULE_PATH
Date: Sun, 18 Jul 2021 17:06:16 +0000
Message-ID: <51852.c882088001@nixpkgs.nixlore.dev>
In-Reply-To: <51852@nixpkgs.nixlore.dev>
References: <51852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51852#issuecomment-882088001
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR was too conservative. Nowaday's, we're moving toward a Nix that doesn't read environment variables by default, so we'll probably remove this feature completely at some point in the future.
