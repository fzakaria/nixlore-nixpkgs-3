From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmidinet: 0.4.3 -> 0.5.0
Date: Tue, 19 Dec 2017 17:11:49 +0000
Message-ID: <32835.r84522925@nixpkgs.nixlore.dev>
In-Reply-To: <32835@nixpkgs.nixlore.dev>
References: <32835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32835#pullrequestreview-84522925
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
building '/nix/store/qhyjxhr6x73lbqj5cyl50lr5zpqb8d4s-qmidinet-0.5.0.tar.gz.drv'...

trying http://downloads.sourceforge.net/qmidinet/qmidinet-0.5.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0   384    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0   367    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  101k  100  101k    0     0   101k      0  0:00:01  0:00:01 --:--:--  178k
cannot build derivation '/nix/store/1lq4rnp3c305a9hbjrjdf5l1qxwiaxr8-qmidinet-0.5.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/1lq4rnp3c305a9hbjrjdf5l1qxwiaxr8-qmidinet-0.5.0.drv' failed
```
