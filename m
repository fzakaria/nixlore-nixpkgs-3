From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv unpacking: Preserve timestamps when copying files breaks zipfiles
Date: Sun, 31 Jan 2016 21:08:08 +0000
Message-ID: <12663.c177611333@nixpkgs.nixlore.dev>
In-Reply-To: <12663@nixpkgs.nixlore.dev>
References: <12663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12663#issuecomment-177611333
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really wouldn't go and fix zip. Guix folks are doing a very similar thing with mtime: https://lists.gnu.org/archive/html/guix-commits/2015-07/msg00462.html
