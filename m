From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinnamon.cjs: init at 4.4.0
Date: Sun, 19 Jan 2020 23:52:07 +0000
Message-ID: <75680.c576061585@nixpkgs.nixlore.dev>
In-Reply-To: <75680@nixpkgs.nixlore.dev>
References: <75680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75680#issuecomment-576061585
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built with
```
 nix-build -E 'with (import ./. { config = { permittedInsecurePackages = ["spidermonkey-52.9.0" ];}; }); cinnamon.cjs'
```
