From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Gitlab and provide a NixOS module to host it
Date: Mon, 26 May 2014 14:41:07 +0000
Message-ID: <2745.c44194729@nixpkgs.nixlore.dev>
In-Reply-To: <2745@nixpkgs.nixlore.dev>
References: <2745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2745#issuecomment-44194729
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two ways i know to accomplish this. One is bundler2nix, the other is custom downloader, because with bundler you can prefetch files. The second option is more easy and probably more reliable, but more space is used, the first is nix way, but requires quite some work.
