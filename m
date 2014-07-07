From: "aflatter" <aflatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-xkb-plugin fails to find xkbcomp (via libxklavier)
Date: Mon, 07 Jul 2014 16:21:18 +0000
Message-ID: <3173.c48201231@nixpkgs.nixlore.dev>
In-Reply-To: <3173@nixpkgs.nixlore.dev>
References: <3173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3173#issuecomment-48201231
X-GitHub-Login: aflatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used something like:

git clone https://github.com/vcunat/nixpkgs /tmp/
cd /tmp/nixpkgs
git checkout p/xfce-xkb
nixos-rebuild switch -I nixpkgs=.
