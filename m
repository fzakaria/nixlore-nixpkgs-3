From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: use toPythonApplication
Date: Mon, 21 May 2018 19:40:37 +0000
Message-ID: <40831.c390760074@nixpkgs.nixlore.dev>
In-Reply-To: <40831@nixpkgs.nixlore.dev>
References: <40831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40831#issuecomment-390760074
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It does look a bit weird that the package is called from within python-packages.nix

I can move the expression to `pkgs/development/python-modules` if you want.
