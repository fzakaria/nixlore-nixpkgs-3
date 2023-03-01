From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell slow for qt5.qtbase
Date: Wed, 01 Mar 2023 14:13:05 +0000
Message-ID: <51347.c1450219632@nixpkgs.nixlore.dev>
In-Reply-To: <51347@nixpkgs.nixlore.dev>
References: <51347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51347#issuecomment-1450219632
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell -p qt5.qtbase` is quick for me

`nix shell "nixpkgs#qt5.qtbase"` is even quicker
