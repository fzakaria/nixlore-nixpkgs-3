From: "Jookia" <Jookia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Digikam has no export plugins available
Date: Fri, 08 Dec 2017 05:47:34 +0000
Message-ID: <25424.c350178910@nixpkgs.nixlore.dev>
In-Reply-To: <25424@nixpkgs.nixlore.dev>
References: <25424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25424#issuecomment-350178910
X-GitHub-Login: Jookia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

environment.variables.XDG_DATA_DIRS = [ "${pkgs.libsForQt5.libkipi}/share" ];

in the nixos configuration fixes this on 17.03
