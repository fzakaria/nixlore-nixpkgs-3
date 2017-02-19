From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: fix search paths in suid processes
Date: Sun, 19 Feb 2017 22:23:26 +0000
Message-ID: <23003.c280954618@nixpkgs.nixlore.dev>
In-Reply-To: <23003@nixpkgs.nixlore.dev>
References: <23003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23003#issuecomment-280954618
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`SYSCONFDIR` and `EXTRASYSCONFDIR` are responsible for searching `/etc`, not `/usr/share`.
