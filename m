From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No icons display in Inkscape, causes crash on opening dialogs
Date: Fri, 06 Sep 2019 22:01:46 +0000
Message-ID: <68185.c529029011@nixpkgs.nixlore.dev>
In-Reply-To: <68185@nixpkgs.nixlore.dev>
References: <68185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68185#issuecomment-529029011
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe `wrapGAppsHook` does not work because of `strictDeps`: https://github.com/NixOS/nixpkgs/blob/8d1510abfb592339e13ce8f6db6f29c1f8b72924/pkgs/applications/graphics/inkscape/default.nix#L25
