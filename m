From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libressl: 2.9.0 -> 2.9.1
Date: Tue, 07 May 2019 12:28:23 +0000
Message-ID: <60925.r234479796@nixpkgs.nixlore.dev>
In-Reply-To: <60925@nixpkgs.nixlore.dev>
References: <60925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60925#pullrequestreview-234479796
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nix-review pr 60925` [1](https://github.com/Mic92/nix-review) on NixOS 19.03

  1 package failed to build:
- linux-steam-integration (netcat-openbsd ,openntpd_nixos ,s6-networking)

  23 package were build:
- acme-client (netcat-openbsd ,openntpd_nixos ,s6-networking)
  - foundationdb (netcat-openbsd ,openntpd_nixos ,s6-networking)
  - foundationdb51 (netcat-openbsd ,openntpd_nixos ,s6-networking)
  - foundationdb52 (netcat-openbsd ,openntpd_nixos ,s6-networking)
  - h2o (netcat-openbsd ,openntpd_nixos ,s6-networking)
  - libressl (netcat-openbsd ,openntpd_nixos ,s6-networking)
  - libressl_2_7 (netcat-openbsd ,openntpd_nixos ,s6-networking)
  - libressl_2_9 (netcat-openbsd ,openntpd_nixos ,s6-networking)
  - mydumper (netcat-openbsd ,openntpd_nixos ,s6-networking)
  - netcat (netcat-openbsd ,openntpd_nixos ,s6-networking)
  - openntpd (netcat-openbsd ,openntpd_nixos ,s6-networking)
  - opensmtpd (netcat-openbsd ,openntpd_nixos ,s6-networking)
  - pony-stable (netcat-openbsd ,openntpd_nixos ,s6-networking)
  - ponyc (netcat-openbsd ,openntpd_nixos ,s6-networking)
  - powerdns (netcat-openbsd ,openntpd_nixos ,s6-networking)
  - python27Packages.foundationdb51 (netcat-openbsd ,openntpd_nixos ,s6-networking)
  - python27Packages.foundationdb52 (netcat-openbsd ,openntpd_nixos ,s6-networking)
  - python27Packages.foundationdb60 (netcat-openbsd ,openntpd_nixos ,s6-networking)
  - python37Packages.foundationdb51 (netcat-openbsd ,openntpd_nixos ,s6-networking)
  - python37Packages.foundationdb52 (netcat-openbsd ,openntpd_nixos ,s6-networking)
  - python37Packages.foundationdb60 (netcat-openbsd ,openntpd_nixos ,s6-networking)
  - s6Networking (netcat-openbsd ,openntpd_nixos ,s6-networking)
  - twa (netcat-openbsd ,openntpd_nixos ,s6-networking)

The Steam runtime fails to build only because no mirrors can provide the sources, not because it fails to build.

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
