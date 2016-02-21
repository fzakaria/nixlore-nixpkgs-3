From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3status needs a default configuration file
Date: Sun, 21 Feb 2016 07:17:24 +0000
Message-ID: <5093.c186763721@nixpkgs.nixlore.dev>
In-Reply-To: <5093@nixpkgs.nixlore.dev>
References: <5093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5093#issuecomment-186763721
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the default config file make sense in most cases? In that case you could patch i3status to look in `$out/etc` with something like `sed -i s: /etc/i3: $out/etc/i3:`

Since this is an old issue with behavior as more or less expected, I am closing this but feel free to reopen or create a PR :-)

On phone, sorry for brevity…
