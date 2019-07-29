From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsForQt5.fcitx-qt5: fix build
Date: Mon, 29 Jul 2019 23:24:09 +0000
Message-ID: <65571.c516199123@nixpkgs.nixlore.dev>
In-Reply-To: <65571@nixpkgs.nixlore.dev>
References: <65571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65571#issuecomment-516199123
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you make `libsForQt5.fcitx-qt5` use `mkDerivaiton` instead of `stdenv.mkDerivation`?

With that this change should be good to merge.
