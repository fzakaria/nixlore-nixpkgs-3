From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] display/desktop managers: change enable to enums
Date: Sat, 30 Apr 2016 13:39:35 +0000
Message-ID: <15096.c215963805@nixpkgs.nixlore.dev>
In-Reply-To: <15096@nixpkgs.nixlore.dev>
References: <15096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15096#issuecomment-215963805
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, `enable` in Nix  is mostly used as a boolean option so `foo.enable` meaning is enable foo or not.
`foo.enabled` stand for "which one of foo options do I enable", but english is not my native language so I might make wrong assumptions.

So in my understanding:
- `desktopManager.enable` -> enable or not desktop manager
- `desktopManager.enabled` -> which desktop manager is enabled
