From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xgboost is only supported in python 3
Date: Wed, 29 Mar 2017 06:18:44 +0000
Message-ID: <24434.c289993987@nixpkgs.nixlore.dev>
In-Reply-To: <24434@nixpkgs.nixlore.dev>
References: <24434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24434#issuecomment-289993987
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check the Nix expression in `python-packages.nix` and see if you can make it work if you modify it. I'm closing this issue because the package has no maintainer and you likely won't find out unless you try to fix it yourself.
