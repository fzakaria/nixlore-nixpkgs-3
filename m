From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.dbus: multiple addresses patch
Date: Sun, 15 Sep 2019 12:25:15 +0000
Message-ID: <68529.c531561333@nixpkgs.nixlore.dev>
In-Reply-To: <68529@nixpkgs.nixlore.dev>
References: <68529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68529#issuecomment-531561333
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so far I tried to use gnome + xorg and tried to run xmonad from terminal there. I can confirm I see error related to dbus. When I rollback to the generation where xmonad works for me and try to run it under gnome I don't see this error but expected `BadAccess` one so I think this is indeed the cause.
