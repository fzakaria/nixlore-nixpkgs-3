From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-personalization-gui: use qt wrapped mkDerivation
Date: Sat, 03 Aug 2019 13:45:17 +0000
Message-ID: <65840.c517925799@nixpkgs.nixlore.dev>
In-Reply-To: <65840@nixpkgs.nixlore.dev>
References: <65840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65840#issuecomment-517925799
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yubikey-personalization-gui is currently broken due to not using the new QT guidelines.

It's actually because it wasn't using qt's `mkDerivation` possibly on inclusion in nixpkgs.
And that part of the documentation hasn't changed.
