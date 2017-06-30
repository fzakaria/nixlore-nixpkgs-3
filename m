From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pharo: 5.0 -> 6.0
Date: Fri, 30 Jun 2017 08:10:04 +0000
Message-ID: <26924.c312204336@nixpkgs.nixlore.dev>
In-Reply-To: <26924@nixpkgs.nixlore.dev>
References: <26924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26924#issuecomment-312204336
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed an update to the latest recommended version of the spur VM (based on feedback on the pharo-dev mailing list since upstream are not making actual source releases nowadays.) The 64-bit VM is now not working properly with my usual test image but I propose to simply live with this for now, since 64-bit support is still an experimental feature and I don't know how stable and compatible it is supposed to be. Hope to fix it with a future PR.
