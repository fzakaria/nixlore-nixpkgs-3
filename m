From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 improvements
Date: Sun, 26 Jan 2014 09:33:18 +0000
Message-ID: <247.c33312916@nixpkgs.nixlore.dev>
In-Reply-To: <247@nixpkgs.nixlore.dev>
References: <247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247#issuecomment-33312916
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in a7d0a53d9ed7f74a206dcda2c36d433e030f6822.

Above commit also removed a bunch of run-time dependency problems for gnome-shell. Following errors/warnings are left to be addressed before we see a working gnome-shell+mutter in action: http://bpaste.net/show/172250/
