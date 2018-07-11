From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zoom GUI is not shown
Date: Wed, 11 Jul 2018 19:04:32 +0000
Message-ID: <43350.c404277321@nixpkgs.nixlore.dev>
In-Reply-To: <43350@nixpkgs.nixlore.dev>
References: <43350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43350#issuecomment-404277321
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also reproduces the issue:
```
nix run -f https://github.com/nixos/nixpkgs/archive/master.tar.gz -u PATH zoom-us -c zoom-us
```
Currently investigating what `zoom-us` needs on the $PATH.
