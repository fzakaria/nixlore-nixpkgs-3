From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unknown SSL protocol error in connection to fedorahosted.org:443
Date: Thu, 03 Sep 2015 19:21:15 +0000
Message-ID: <9640.c137547264@nixpkgs.nixlore.dev>
In-Reply-To: <9640@nixpkgs.nixlore.dev>
References: <9640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9640#issuecomment-137547264
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-prefetch-url https://fedorahosted.org/releases/l/i/liberation-fonts/liberation-fonts-ttf-2.00.1.tar.gz` works for me fine. Are you sure it wasn't just a temporary error, likely on the side of the server? EDIT: I re-checked by a standard nix-build.
