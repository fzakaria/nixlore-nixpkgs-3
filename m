From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wine: reorganize packages
Date: Sun, 28 May 2017 21:44:24 +0000
Message-ID: <26152.c304542348@nixpkgs.nixlore.dev>
In-Reply-To: <26152@nixpkgs.nixlore.dev>
References: <26152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26152#issuecomment-304542348
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `wineWow` is more unstable than we have thought -- for example 32-bit wine in `wineWow` doesn't support GTK for some reason. I'll try to fix this a bit and revert to having `wine32` by default for now if get no luck.
