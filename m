From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env not finding package phpfpm
Date: Wed, 16 Mar 2016 19:57:00 +0000
Message-ID: <13961.c197518362@nixpkgs.nixlore.dev>
In-Reply-To: <13961@nixpkgs.nixlore.dev>
References: <13961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13961#issuecomment-197518362
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

php-fpm is actually part of the `php` package, so `nix-env -i php`. To find packages, there is http://nixos.org/nixos/packages.html
