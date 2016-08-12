From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy update to 0.9
Date: Fri, 12 Aug 2016 09:27:56 +0000
Message-ID: <17678.c239401976@nixpkgs.nixlore.dev>
In-Reply-To: <17678@nixpkgs.nixlore.dev>
References: <17678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17678#issuecomment-239401976
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like you are using https://github.com/cstrahan/go2nix
You should use the one provided in `nixpkgs` https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/go2nix/default.nix
