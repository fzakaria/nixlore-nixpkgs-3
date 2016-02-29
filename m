From: "dckc" <dckc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Tortoisehg 3.7.1 and icon_path fix
Date: Mon, 29 Feb 2016 18:40:40 +0000
Message-ID: <13523.c190325660@nixpkgs.nixlore.dev>
In-Reply-To: <13523@nixpkgs.nixlore.dev>
References: <13523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13523#issuecomment-190325660
X-GitHub-Login: dckc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I haven't tried `--root`. I tried `--prefix`, only to realize it's an install-time thing, but the `/usr/share` value seems to be needed a build time. I wonder if that applies to `--root`. I guess I'll find out.
