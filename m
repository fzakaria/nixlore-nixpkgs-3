From: "jonahbron" <jonahbron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: non-nixos: Could not initialize GLX, Aborted (core dumped)
Date: Wed, 03 Apr 2024 21:46:16 +0000
Message-ID: <82959.c2035657025@nixpkgs.nixlore.dev>
In-Reply-To: <82959@nixpkgs.nixlore.dev>
References: <82959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82959#issuecomment-2035657025
X-GitHub-Login: jonahbron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm encountering this issue on a derivation of Debian Testing on Intel Iris hw, trying to run [kitty](https://search.nixos.org/packages?channel=23.11&show=kitty&from=0&size=50&sort=relevance&type=packages&query=kitty).

Both of the suggested values for `QT_XCB_GL_INTEGRATION` have no effect.

Invoking kitty through nixGL **does work** for me.
