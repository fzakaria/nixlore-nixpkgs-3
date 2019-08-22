From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Lua: consolidate setup hooks
Date: Thu, 22 Aug 2019 08:38:59 +0000
Message-ID: <67239.rc316558837@nixpkgs.nixlore.dev>
In-Reply-To: <67239.patch.d6f151c9ef43@nixpkgs.nixlore.dev>
References: <67239@nixpkgs.nixlore.dev> <67239.patch.d6f151c9ef43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67239#discussion_r316558837
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -64,17 +64,18 @@ in
>  with self; {

next on my list would be to remove this dangerous `with self;`
