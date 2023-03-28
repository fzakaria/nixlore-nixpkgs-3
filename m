From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "No layout section was found in the file: '/etc/X11/xorg.conf'" when running `aticonfig`
Date: Tue, 28 Mar 2023 14:18:14 +0000
Message-ID: <24873.c1486984310@nixpkgs.nixlore.dev>
In-Reply-To: <24873@nixpkgs.nixlore.dev>
References: <24873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24873#issuecomment-1486984310
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we don't have a package which provides `aticonfig` anymore

https://search.nixos.org/options?channel=unstable&show=services.xserver.exportConfiguration&from=0&size=50&sort=relevance&type=packages&query=exportConfiguration has to be enabled to have a xorg.conf but it's not required for much i assume because it's false by default
