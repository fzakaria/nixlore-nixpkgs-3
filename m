From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplipWithPlugin: hp-setup and hp-plugin broken
Date: Sat, 09 Jan 2021 05:45:25 +0000
Message-ID: <21796.c757101426@nixpkgs.nixlore.dev>
In-Reply-To: <21796@nixpkgs.nixlore.dev>
References: <21796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21796#issuecomment-757101426
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a lot of paths being patched!  If I also patch the `prop.ppd_search_path` definition to include `/var/lib/cups/path/share` then that solves the crash for me, and I can add and use my printer.  I've opened a PR ^.
