From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Better xdg_utils
Date: Sun, 16 Aug 2015 18:12:25 +0000
Message-ID: <9282.c131598318@nixpkgs.nixlore.dev>
In-Reply-To: <9282@nixpkgs.nixlore.dev>
References: <9282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9282#issuecomment-131598318
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, that looks crazy. But if you look at the `cups.desktop` before this change you'll notice it is set to `/nix/store/*-xdg_utils-*/bin/xdg-open` there too. That works because all this `xdg-open` does is fires up a browser on the specified cups-config URL.
