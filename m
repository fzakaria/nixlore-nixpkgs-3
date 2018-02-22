From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discover: init at 5.15.3
Date: Thu, 22 Feb 2018 03:24:06 +0000
Message-ID: <34756.c367555607@nixpkgs.nixlore.dev>
In-Reply-To: <34756@nixpkgs.nixlore.dev>
References: <34756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34756#issuecomment-367555607
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I haven't given up completely on this yet. 

Discover can be used to handle things obtained through "Get New Hot Stuff" such as icons, wallpapers, plasma widgets and so on. When (if?) we get flatpak support at some point, discover can be used for that too. And should anyone decide to write a nix-env backend that would be an option as well.

In my opinion, the "Get Hot New Stuff" use-case is sufficiently strong to include discover.

Note: The appstream bits are included in #35308.
