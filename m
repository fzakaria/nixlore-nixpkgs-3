From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Composer needs more ram
Date: Fri, 22 Nov 2019 11:48:12 +0000
Message-ID: <73816.c557502491@nixpkgs.nixlore.dev>
In-Reply-To: <73816@nixpkgs.nixlore.dev>
References: <73816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73816#issuecomment-557502491
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not really make sense to me. Why not adding -dmemory_limit=512M or other value here? https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/php-packages.nix#L91

This problem will have also other users when using composer.
