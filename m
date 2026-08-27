From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Autorecon: init at 0-unstable-2025-11-16
Date: Thu, 27 Aug 2026 11:23:14 +0000
Message-ID: <525356.rc3871233990@nixpkgs.nixlore.dev>
In-Reply-To: <525356.patch.491d2eb7a45c@nixpkgs.nixlore.dev>
References: <525356@nixpkgs.nixlore.dev> <525356.patch.491d2eb7a45c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525356#discussion_r3871233990
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260827112314.6Wxu7aEhphUus15mTomS75caHTnq1V6yfkYC6ZqO9wg@z>

> diff --git a/pkgs/by-name/au/autorecon/package.nix b/pkgs/by-name/au/autorecon/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  smbmap,
> +  sslscan,
> +}:
> +# the following optional deps are not packaged in nix
> +# oscanner
> +# oracle-scanner
> +# redis-tools
> +# smbclient smbclient-ng?

```
$ nix-locate bin/smbclient
smbclient-ng.out                                  2,565 x /nix/store/4zm47201q2v2vx55sg93v4yiz8wzkqlm-smbclient-ng-3.1.0/bin/smbclientng
samba4Full.out                                  204,144 x /nix/store/0mg8jj40ykaj51r2w00kc3j1vxq1lwav-samba-4.23.10/bin/smbclient
samba.out                                       203,904 x /nix/store/dr3d5ahyhrf2kc7lb4y1iyk2w1ymd0f0-samba-4.23.10/bin/smbclient
```
