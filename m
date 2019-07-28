From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscad: Use qt5's own mkDerivation
Date: Sun, 28 Jul 2019 21:40:53 +0000
Message-ID: <65522.c515797407@nixpkgs.nixlore.dev>
In-Reply-To: <65522@nixpkgs.nixlore.dev>
References: <65522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65522#issuecomment-515797407
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, noticed that this was using `qt5` and `libsForQt5` directly. Can you fix this also?

(similar to the situation with not using `pythonPackages` in python-modules`)
