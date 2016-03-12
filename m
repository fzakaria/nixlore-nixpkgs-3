From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdevelop: 4.7.1 -> 4.7.3
Date: Sat, 12 Mar 2016 17:43:33 +0000
Message-ID: <13843.c195779408@nixpkgs.nixlore.dev>
In-Reply-To: <13843@nixpkgs.nixlore.dev>
References: <13843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13843#issuecomment-195779408
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds for me too, but I didn't even try to run it because it needs to be in the proper environment (e.g. not with KDE from stable nixpkgs running alongside on my system). I'll test it with my whole system and report back.

If you use NixOS it should run fine if you install it with nix-env and don't have incompatible KDE software also installed, only you may need to run "kbuildsycoca4".
