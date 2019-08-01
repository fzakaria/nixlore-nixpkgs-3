From: "jimstutt" <jimstutt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rxvt_unicode: fix build
Date: Thu, 01 Aug 2019 15:38:15 +0000
Message-ID: <60139.c517341204@nixpkgs.nixlore.dev>
In-Reply-To: <60139@nixpkgs.nixlore.dev>
References: <60139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60139#issuecomment-517341204
X-GitHub-Login: jimstutt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-env -aqP rxvt_unicode
error: selector 'rxvt_unicode' matches no derivations.
nix-env -aqP rxvt-unicode
error: selector 'rxvt-unicode' matches no derivations.
nixos: 19.03
'channel: unstable
