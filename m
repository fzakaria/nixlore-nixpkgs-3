From: "woehr" <woehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add crosstool-ng package
Date: Mon, 30 Mar 2015 16:06:59 +0000
Message-ID: <6952.c87736790@nixpkgs.nixlore.dev>
In-Reply-To: <6952@nixpkgs.nixlore.dev>
References: <6952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6952#issuecomment-87736790
X-GitHub-Login: woehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've nearly got ct-ng working standalone but am running into a problem. One of the components (cross-gdb) of the toolchain sample I'm trying to build is failing during its configure because it can't the termcap library. It seems this should be provided by ncurses, but it isn't (except the header in its include). Any ideas?

Once I have ct-ng working standalone I'll push it along with the function for creating derivations from configs and the arm cross toolchains (as separate commits this time :smile: ).
