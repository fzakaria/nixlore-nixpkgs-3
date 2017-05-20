From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Qt: purify plugin paths, unify Linux and Darwin builders
Date: Sat, 20 May 2017 01:45:46 +0000
Message-ID: <25285.c302843233@nixpkgs.nixlore.dev>
In-Reply-To: <25285@nixpkgs.nixlore.dev>
References: <25285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25285#issuecomment-302843233
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel This seem to have broke how `libsForQt5.fcitx-qt5` is supposed to work. Any idea / suggestion on how this could be fixed?

Update: To be more precise, 6169bd98f51429d7da4f2fc296357d8e6d828751 seems to be the cause.
