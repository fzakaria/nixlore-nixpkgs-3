From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 0.25.2 -> 0.56.12
Date: Sat, 10 Nov 2018 19:26:38 +0000
Message-ID: <49685.c437613389@nixpkgs.nixlore.dev>
In-Reply-To: <49685@nixpkgs.nixlore.dev>
References: <49685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49685#issuecomment-437613389
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  but xdg-settings and xdg-mime have lots of assumptions on the path of gnom, /usr/share, /usr/bin/file, ... that it is impractical to patch every single path by hand.

Those scripts are currently within `xdg_utils` so you can remove them from $out and add a symlink to them instead.
