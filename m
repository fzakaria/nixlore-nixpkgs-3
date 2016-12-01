From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Darwin closed-source apps: init Steam, Spotify
Date: Thu, 01 Dec 2016 10:25:59 +0000
Message-ID: <20670.c264135635@nixpkgs.nixlore.dev>
In-Reply-To: <20670@nixpkgs.nixlore.dev>
References: <20670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20670#issuecomment-264135635
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mpscholten IMO this will lead to nixpkgs repo bloat, so separate repo will be better. Why do we need these macOS only binary things?
- The natural way to have software in NixOS is to install it from nixpkgs
- The natural way to have software in macOS is to get .dmg from web and copy an app from it

In my opinion the real need to add a package for Darwin is when it does invasion into the sytem or is not available in binary form for macOS
