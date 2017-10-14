From: "syslino" <syslino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PCF fonts no longer selectable via lxappearance or via termite config
Date: Sat, 14 Oct 2017 08:39:25 +0000
Message-ID: <22607.c336620542@nixpkgs.nixlore.dev>
In-Reply-To: <22607@nixpkgs.nixlore.dev>
References: <22607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22607#issuecomment-336620542
X-GitHub-Login: syslino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just found this and thought it might be worth mentioning.
I had to delete `/etc/fonts/conf.d/70-no-bitmaps.conf` to get terminus/tewi fonts recognized by fontconfig on my arch box.
Hope this helps!
