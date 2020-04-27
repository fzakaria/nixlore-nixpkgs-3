From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.03 Installer: Manual opens in Editor
Date: Mon, 27 Apr 2020 17:10:37 +0000
Message-ID: <86095.c620116068@nixpkgs.nixlore.dev>
In-Reply-To: <86095@nixpkgs.nixlore.dev>
References: <86095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86095#issuecomment-620116068
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/86137 for my investigation.
This issue is triggered because in 20.03 we use nixos's nixos-manual.desktop, and before we made a manual desktop item that forced to open firefox.
