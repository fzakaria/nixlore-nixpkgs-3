From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snipe-it: init at 4.8.0 + module
Date: Tue, 18 Feb 2020 16:19:04 +0000
Message-ID: <80037.c587544168@nixpkgs.nixlore.dev>
In-Reply-To: <80037@nixpkgs.nixlore.dev>
References: <80037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80037#issuecomment-587544168
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, by adding the lines shown below, I've been able to get composer to be deterministic:

https://github.com/NixOS/nixpkgs/blob/b01b8adfa529f9f1a06df76cfd25af3bc40b5dfe/pkgs/build-support/composer/fetchcomposer.nix#L23-L24
