From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Patch systemd-nspawn to check /etc/localtime against /etc/zoneinfo instead of /usr/share/zoneinfo
Date: Mon, 25 May 2020 17:43:12 +0000
Message-ID: <88852.c633665216@nixpkgs.nixlore.dev>
In-Reply-To: <88852@nixpkgs.nixlore.dev>
References: <88852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88852#issuecomment-633665216
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could set `systemd.package` in your NixOS configuration, and import nixpkgs from an unstable nixpkgs:

https://discourse.nixos.org/t/installing-only-a-single-package-from-unstable/5598/4
