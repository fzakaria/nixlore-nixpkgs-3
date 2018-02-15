From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] syncthing: Add discovery/relay servers, improve build
Date: Thu, 15 Feb 2018 02:55:05 +0000
Message-ID: <34831.c365812341@nixpkgs.nixlore.dev>
In-Reply-To: <34831@nixpkgs.nixlore.dev>
References: <34831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34831#issuecomment-365812341
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing to apologize for - we all get busy with other things.

It makes sense to split them up if they are likely to be used independently.

As for the approach using ```common.nix``` - there is technically nothing wrong with it, it just isn't how most of the other packages are done. Have a look at https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/cudatoolkit/default.nix as an example of using a function.
