From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clementine: added switches for optional dependences
Date: Sat, 11 Mar 2017 12:40:39 +0000
Message-ID: <23730.c285864251@nixpkgs.nixlore.dev>
In-Reply-To: <23730@nixpkgs.nixlore.dev>
References: <23730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23730#issuecomment-285864251
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it again with `clementine.ipod = false;` in `~/.nixpkgs/config.nix`, and sandboxig works as expected, but `nix-shell -p clementine --run "clementine-review wip"` still complains about libplist-1.12, even with false as the default value.
I wonder if i'm doing something wrong there.
Also, the build is still not working, and i have no idea why.
