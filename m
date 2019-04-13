From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard module issue / upgrade 18.09 -> 19.03
Date: Sat, 13 Apr 2019 19:37:10 +0000
Message-ID: <56040.c482872057@nixpkgs.nixlore.dev>
In-Reply-To: <56040@nixpkgs.nixlore.dev>
References: <56040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56040#issuecomment-482872057
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am seeing the same thing. The module is neither in `/run/booted-system/kernel-modules/`, nor in `/run/current-system/kernel-modules/`, but `lsmod` shows that it is loaded 😕.
