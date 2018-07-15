From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Update nginx modules
Date: Sun, 15 Jul 2018 21:30:49 +0000
Message-ID: <43580.c405119847@nixpkgs.nixlore.dev>
In-Reply-To: <43580@nixpkgs.nixlore.dev>
References: <43580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43580#issuecomment-405119847
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Normal build
```
nox-review pr 43580
=== Reviewing PR 43580 : Update nginx modules
==> We're in a git repo, trying to fetch it
==> Fetching base (master)
==> Fetching PR
==> Fetching extra history for merging
==> Merging PR into base
Автослияние pkgs/servers/http/nginx/modules.nix
Building in /run/user/1737/nox-review-2wghx5h_: nginxMainline nginxUnstable nginx devpi-client devpi-server nginxShibboleth
Invoking nix-build -A nginxMainline -A nginxUnstable -A nginx -A devpi-client -A devpi-server -A nginxShibboleth /home/lf/.nox/nixpkgs
/nix/store/c0z6hdm1vw3nhbznkpalniv8bjwc2nh9-nginx-1.15.1
/nix/store/c0z6hdm1vw3nhbznkpalniv8bjwc2nh9-nginx-1.15.1
/nix/store/ji8408na4br9np56j12pa208hlyslf9x-nginx-1.14.0
/nix/store/rz7137ylhimcp5v52p0qshqpdq2q5fan-devpi-client-3.1.0
/nix/store/sxjqxfxv6f6ccsw32f2pfski8l9hiwhw-devpi-server-4.4.0
/nix/store/xczawcvj0z4shg2scyhhsqj5lxpsmgz4-nginx-1.14.0
Result in /run/user/1737/nox-review-2wghx5h_
итого 0
lrwxrwxrwx 1 lf lf 56 июл 16 00:29 result -> /nix/store/c0z6hdm1vw3nhbznkpalniv8bjwc2nh9-nginx-1.15.1
lrwxrwxrwx 1 lf lf 56 июл 16 00:29 result-2 -> /nix/store/ji8408na4br9np56j12pa208hlyslf9x-nginx-1.14.0
lrwxrwxrwx 1 lf lf 62 июл 16 00:29 result-3 -> /nix/store/rz7137ylhimcp5v52p0qshqpdq2q5fan-devpi-client-3.1.0
lrwxrwxrwx 1 lf lf 62 июл 16 00:29 result-4 -> /nix/store/sxjqxfxv6f6ccsw32f2pfski8l9hiwhw-devpi-server-4.4.0
lrwxrwxrwx 1 lf lf 56 июл 16 00:29 result-5 -> /nix/store/xczawcvj0z4shg2scyhhsqj5lxpsmgz4-nginx-1.14.0

```
