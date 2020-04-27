From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix-installed Wine 5.0 fails to initialize OpenGL
Date: Mon, 27 Apr 2020 17:22:33 +0000
Message-ID: <85509.c620122281@nixpkgs.nixlore.dev>
In-Reply-To: <85509@nixpkgs.nixlore.dev>
References: <85509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85509#issuecomment-620122281
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dukc Could you test the latest `master` of `nixGL`, hopefully it will work for you. I did not tested it with `wine` however, just a 32bit linux executable with opengl.

I see that not only have you added 32-bit overloads, you also have made NixGL easier to use (as its one-phase install now). Excellent job -and Wine works like clock now.

Thanks everybody for the help.
