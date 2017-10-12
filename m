From: "AttilaVM" <AttilaVM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PythonMagick can't be imported after installation.
Date: Thu, 12 Oct 2017 20:23:34 +0000
Message-ID: <30357.c336255086@nixpkgs.nixlore.dev>
In-Reply-To: <30357@nixpkgs.nixlore.dev>
References: <30357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30357#issuecomment-336255086
X-GitHub-Login: AttilaVM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

but I can run nix-shell only if I change the function arguments to

`with import <nixpkgs>{};`

and because of this nix-build will fail, becuase of missing arguments.

So it is ok the change the arguments fix the package and change it back? Is it the common practice?
