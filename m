From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build wineWow by default
Date: Thu, 09 Jan 2020 20:29:58 +0000
Message-ID: <32435.c572741214@nixpkgs.nixlore.dev>
In-Reply-To: <32435@nixpkgs.nixlore.dev>
References: <32435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32435#issuecomment-572741214
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm currently using `(wineStaging.override { wineBuild = "wineWow"; })` as explained on https://nixos.wiki/wiki/Wine but that rebuilds Wine from source on every update which takes forever.

Is this still the right way to do it?

What's the difference between this and the `wineWowPackages.staging` mentioned above?
