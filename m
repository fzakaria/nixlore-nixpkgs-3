From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-desktop: use yarn2nix-moretea
Date: Mon, 26 Aug 2019 20:32:59 +0000
Message-ID: <67528.c525020578@nixpkgs.nixlore.dev>
In-Reply-To: <67528@nixpkgs.nixlore.dev>
References: <67528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67528#issuecomment-525020578
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails to execute for me with
```
Error launching app
Unable to find Electron app at /nix/store/yndjwq20a2kw5pnqizkb3z8m11gwg0k7-riot-desktop-1.3.3/share/riot/electron

Cannot find module '/nix/store/yndjwq20a2kw5pnqizkb3z8m11gwg0k7-riot-desktop-1.3.3/share/riot/electron'
Require stack:
- /nix/store/w37bnpxqdi31ycaza18w4wgx8w1gc89c-electron-5.0.8/lib/electron/resources/default_app.asar/main.js
- 
```
