From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscodium not working with xmonad?
Date: Sun, 23 Feb 2020 02:33:29 +0000
Message-ID: <80749.c590019711@nixpkgs.nixlore.dev>
In-Reply-To: <80749@nixpkgs.nixlore.dev>
References: <80749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80749#issuecomment-590019711
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you try the executable from `nix-build -I nixpkgs=https://api.github.com/repos/NixOS/nixpkgs/tarball/master "<nixpkgs>" -A vscodium`?
