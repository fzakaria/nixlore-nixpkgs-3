From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentx: 2.3.5 -> 2.3.7
Date: Thu, 02 Apr 2020 00:26:28 +0000
Message-ID: <84046.c607554372@nixpkgs.nixlore.dev>
In-Reply-To: <84046@nixpkgs.nixlore.dev>
References: <84046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84046#issuecomment-607554372
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[17:26:00] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ nix-build -A opentx.src --check
checking outputs of '/nix/store/6fd30k0x0j9wy80kjbzqfrghr4jvi8xk-source.drv'...

trying https://github.com/opentx/opentx/archive/release/2.3.7.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   128    0   128    0     0    384      0 --:--:-- --:--:-- --:--:--   385
100 18.8M    0 18.8M    0     0  2899k      0 --:--:--  0:00:06 --:--:-- 3475k
unpacking source archive /build/2.3.7.tar.gz
/nix/store/7hz9dp5y5shpfgjbmz4jnd44nhfsqw37-source
[17:26:19] jon@jon-desktop /home/jon/projects/nixpkgs (master)
```
