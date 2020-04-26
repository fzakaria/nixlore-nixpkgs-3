From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix-installed Wine 5.0 fails to initialize OpenGL
Date: Sun, 26 Apr 2020 10:30:48 +0000
Message-ID: <85509.c619525500@nixpkgs.nixlore.dev>
In-Reply-To: <85509@nixpkgs.nixlore.dev>
References: <85509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85509#issuecomment-619525500
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(nixGL author here). I had never tested nixGL with 32 bit binaries. Could you open a bug in the nixGL bugtracker, I'll have a look at it.

I actually opened the ticket myself and already found a solution. I'll try to push a fix today.
