From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove wlroots and rootston
Date: Wed, 04 Apr 2018 01:38:03 +0000
Message-ID: <38344.c378452033@nixpkgs.nixlore.dev>
In-Reply-To: <38344@nixpkgs.nixlore.dev>
References: <38344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38344#issuecomment-378452033
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does nix have a place where packages can go that you guys can use for testing but that end users can't easily get at?

Well, we could e.g. consider marking it as `broken` but that's not really the intended use:
> If set to true, the package is marked as “broken”, meaning that it won’t show up in nix-env -qa, and cannot be built or installed. Such packages should be removed from Nixpkgs eventually unless they are fixed.

(Edit: But just as a side note: There are obviously still ways to install broken packages.)

But to be honest I don't really get the end user problem - why would anyone use rootston as main compositor?
