From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mariadb: 10.2.17 -> 10.3.15
Date: Sat, 13 Apr 2019 21:43:30 +0000
Message-ID: <44343.c482892447@nixpkgs.nixlore.dev>
In-Reply-To: <44343@nixpkgs.nixlore.dev>
References: <44343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44343#issuecomment-482892447
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this PR still relevant? ~10.3.12 is already on master~ (https://github.com/NixOS/nixpkgs/blob/68ba646f83f95da67a7fa58845fed8f66e25d63b/pkgs/servers/sql/mariadb/default.nix#L25). ~The install flags are also used~ (https://github.com/NixOS/nixpkgs/blob/68ba646f83f95da67a7fa58845fed8f66e25d63b/pkgs/servers/sql/mariadb/default.nix#L57-L68). ~`utf8mb4` is also used~ (https://github.com/NixOS/nixpkgs/blob/68ba646f83f95da67a7fa58845fed8f66e25d63b/pkgs/servers/sql/mariadb/default.nix#L53).

Edit: Sorry for the confusion. The above is incorrect. This seems very much relevant.
