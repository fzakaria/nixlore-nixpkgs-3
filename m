From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway-beta module: prevents cli args from getting to sway
Date: Sat, 01 Dec 2018 01:05:03 +0000
Message-ID: <51303.c443384851@nixpkgs.nixlore.dev>
In-Reply-To: <51303@nixpkgs.nixlore.dev>
References: <51303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51303#issuecomment-443384851
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc: @gnidorah @primeos Is there a reason that `pkgs.writeShellScriptBin` is used instead of something like `makeWrapper` ?
