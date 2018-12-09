From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia_x11: 390.87 -> 410.66
Date: Sun, 09 Dec 2018 21:47:47 +0000
Message-ID: <48661.c445574873@nixpkgs.nixlore.dev>
In-Reply-To: <48661@nixpkgs.nixlore.dev>
References: <48661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48661#issuecomment-445574873
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#51294 doesn't depend on #49703 though it should still work even if you merge both. Just adding `nvidiaLegacy390` to `videoDrivers` should work just fine after merging #51294. Though I would prefer #49703 over mine.
