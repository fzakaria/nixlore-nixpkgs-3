From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscad: not using qt5 and libsForQt5 directly
Date: Mon, 29 Jul 2019 01:09:20 +0000
Message-ID: <65531.c515812019@nixpkgs.nixlore.dev>
In-Reply-To: <65531@nixpkgs.nixlore.dev>
References: <65531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65531#issuecomment-515812019
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would fail to build unless I called it with `libsForQt5` and not `qt5`...

Guess we should switch it to that?
