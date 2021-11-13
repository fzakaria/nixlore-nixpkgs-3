From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Matplotlib with enableQt = false will attempt to use Qt and if Qt is imported by another package
Date: Sat, 13 Nov 2021 16:26:27 +0000
Message-ID: <85046.c968094950@nixpkgs.nixlore.dev>
In-Reply-To: <85046@nixpkgs.nixlore.dev>
References: <85046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85046#issuecomment-968094950
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried plotting a figure with matplotlib default setting (no config files, no additional settings in Nix config), and it worked. I think it uses the tk backend.
