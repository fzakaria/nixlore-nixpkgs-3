From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus-table needs gsettings
Date: Sat, 20 Apr 2019 10:22:44 +0000
Message-ID: <56621.c485086623@nixpkgs.nixlore.dev>
In-Reply-To: <56621@nixpkgs.nixlore.dev>
References: <56621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56621#issuecomment-485086623
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, adding `wrapGAppsHook` to `nativeBuildInputs` stops the `ibus-setup` error message, but preference dialogs still do not show and all of the problems with actually using `ibus-table` remain.
