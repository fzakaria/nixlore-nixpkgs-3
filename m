From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: package diagrams-rasterific and deps
Date: Sat, 30 Aug 2014 07:31:02 +0000
Message-ID: <3840.c53951443@nixpkgs.nixlore.dev>
In-Reply-To: <3840@nixpkgs.nixlore.dev>
References: <3840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3840#issuecomment-53951443
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ocharles, it's sufficient to disable `doCheck` in the the nix file. Our tools won't overwrite that setting.
