From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: 4.4.0.r1 -> 5.6.1
Date: Sun, 08 Mar 2020 01:09:33 +0000
Message-ID: <81207.c596154374@nixpkgs.nixlore.dev>
In-Reply-To: <81207@nixpkgs.nixlore.dev>
References: <81207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81207#issuecomment-596154374
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you mind providing reproduction steps for the `websocket` error? I ran nix-shell on the derivation and didn't get an error when importing websocket.

Also, I think I just fixed the `XDG_DATA_DIRS` issue (thank you @worldofpeace!). As a side note, why isn't `xdg` patched by nixpkgs to ignore entries starting with `/nix/store/`?
