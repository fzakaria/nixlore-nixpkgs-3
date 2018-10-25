From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Conda doesn't work ("relocation error: /usr/lib/libc.so")
Date: Thu, 25 Oct 2018 07:23:34 +0000
Message-ID: <48780.c432942746@nixpkgs.nixlore.dev>
In-Reply-To: <48780@nixpkgs.nixlore.dev>
References: <48780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48780#issuecomment-432942746
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for checking it out, then I know it's probably something with my setup.

Yes, after I upgraded to 18.09 it was `conda-shell-${version}` that was available in the path. I've tried to remove `~/.conda`
