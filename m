From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Tracker: no miners
Date: Fri, 12 Feb 2021 08:54:29 +0000
Message-ID: <53110.c778065313@nixpkgs.nixlore.dev>
In-Reply-To: <53110@nixpkgs.nixlore.dev>
References: <53110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53110#issuecomment-778065313
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have this problem but I only have a tracker3 command (gnome-music still shows my music) and I cannot change the search locations in gnome settings either.
`systemctl status | grep tracker` finds `tracker-miner-fs-3.service`.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.13, NixOS, 21.03.20210208.8c87313 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - nixpkgs: `/nix/store/milbcj3ck45mipsi0xmgx29a42qx6h09-source`
