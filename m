From: "garrett-hopper" <garrett-hopper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Patch systemd-nspawn to check /etc/localtime against /etc/zoneinfo instead of /usr/share/zoneinfo
Date: Mon, 25 May 2020 17:17:48 +0000
Message-ID: <88852.c633658324@nixpkgs.nixlore.dev>
In-Reply-To: <88852@nixpkgs.nixlore.dev>
References: <88852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88852#issuecomment-633658324
X-GitHub-Login: garrett-hopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's worth noting that this doesn't appear to cause any issues, so I'd be alright with just closing it unresolved. I just figured it would be an easy fix. I'm surprised to learn that it doesn't happen on your machine though.
