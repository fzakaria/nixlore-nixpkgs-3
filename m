From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system-config-printer: 1.5.11 -> 1.5.12
Date: Sat, 12 Oct 2019 21:31:10 +0000
Message-ID: <70931.c541363120@nixpkgs.nixlore.dev>
In-Reply-To: <70931@nixpkgs.nixlore.dev>
References: <70931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70931#issuecomment-541363120
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We already use python3: https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L6423

I see. Can we get rid of that? I find it makes the expression hard to read, and overriding shouldn't be any different.
