From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libEGL.so.1: undefined reference to `wl_proxy_*`
Date: Fri, 02 Sep 2016 18:35:03 +0000
Message-ID: <16779.c244454583@nixpkgs.nixlore.dev>
In-Reply-To: <16779@nixpkgs.nixlore.dev>
References: <16779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16779#issuecomment-244454583
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mesa's libEGL certainly seems to be linked correctly against high-enough wayland versions (I disregard 16.03 for this). These missing symbols have been present since wayland 1.10 which we have on master since April.
