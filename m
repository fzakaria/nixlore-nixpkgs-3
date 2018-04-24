From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nfs-utils, tcp_wrappers, libnfsidmap: cleanup, fix w/musl
Date: Tue, 24 Apr 2018 23:58:29 +0000
Message-ID: <39448.c384116919@nixpkgs.nixlore.dev>
In-Reply-To: <39448@nixpkgs.nixlore.dev>
References: <39448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39448#issuecomment-384116919
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39448&attempt_id=1152a89f-d653-480b-8f27-9130676c9ca7)

Attempted: libnfsidmap, nfs-utils

Partial log (click to expand)
```
these derivations will be built:
  /nix/store/0jpckfqy82zwz7p5bbjl6vnd6mqkpik4-gnutls-3.6.2.drv
  /nix/store/i2jvxjjq6vnd04p3ym5aszkvhrmidpzz-libmicrohttpd-0.9.59.drv
  /nix/store/5yjy1fcqbdxnl6halvmfkpr12qqnj8hx-systemd-238.drv
  /nix/store/bn520wxpbianpw4lx7g04ph8mvc169d4-util-linux-2.31.1.drv
  /nix/store/dh51impz41apd76q6gqr7321p2257xz1-lvm2-2.02.177.drv
  /nix/store/gcg4bzi5fhv7s6j6w1349bzmyp2ih8hx-nfs-utils-2.1.1.drv
waiting for locks or build slots...
/nix/store/qh5pczmmcf5rb4yim0m88aq518vaakn5-libnfsidmap-0.25
/nix/store/z83x9d1hhbzs9jwsw4fnzx3i0jksjksv-nfs-utils-2.1.1
```
