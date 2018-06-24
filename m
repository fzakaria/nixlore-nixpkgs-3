From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: WINEARCH set to win64 but '/tmp/prefix' is a 32-bit installation
Date: Sun, 24 Jun 2018 11:24:11 +0000
Message-ID: <40023.c399749262@nixpkgs.nixlore.dev>
In-Reply-To: <40023@nixpkgs.nixlore.dev>
References: <40023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40023#issuecomment-399749262
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ikervagyok Hi. Any plans to add something like `wine64 = wineStaging.override { wineBuild = "wineWow"; }` to `all-packages.nix`, so hydra will build this for us? Because rebuilding it on client machine each time after NixOS update takes some time.
