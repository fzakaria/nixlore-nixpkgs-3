From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft-server: 1.14 -> 1.14.3
Date: Thu, 27 Jun 2019 17:58:41 +0000
Message-ID: <63848.c506449149@nixpkgs.nixlore.dev>
In-Reply-To: <63848@nixpkgs.nixlore.dev>
References: <63848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63848#issuecomment-506449149
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no problem with this being done. But is this pattern being done for other software? For example postgresql has multiple versions in the all-packages namespace. https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L14635. Obviously postgresql versions are more important that minecraft-server versions so rules may not apply to this package.
