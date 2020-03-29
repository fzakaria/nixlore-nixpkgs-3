From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zotero cannot open file chooser dialog
Date: Sun, 29 Mar 2020 21:17:30 +0000
Message-ID: <83699.c605703093@nixpkgs.nixlore.dev>
In-Reply-To: <83699@nixpkgs.nixlore.dev>
References: <83699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83699#issuecomment-605703093
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe phases is messing this up https://github.com/NixOS/nixpkgs/blob/592507780c4e8f851d67b9ad6510663697e332b3/pkgs/applications/office/zotero/default.nix#L47. It should instead probably set `dontBuild = true;` `dontConfigure = true;`
