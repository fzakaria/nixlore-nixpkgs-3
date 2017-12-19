From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gparted: 0.29.0 -> 0.30.0
Date: Tue, 19 Dec 2017 12:27:09 +0000
Message-ID: <32841.r84431200@nixpkgs.nixlore.dev>
In-Reply-To: <32841@nixpkgs.nixlore.dev>
References: <32841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32841#pullrequestreview-84431200
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
trying http://kent.dl.sourceforge.net/sourceforge/gparted/gparted-0.30.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0   308    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (56) Recv failure: Connection reset by peer
error: cannot download gparted-0.30.0.tar.gz from any mirror
builder for ‘/nix/store/53wfsak292flaggsz8mnarbdp5fbx5cz-gparted-0.30.0.tar.gz.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/xv6x609bsbdzg2f46lzpf5cpvciv6g4s-gparted-0.30.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/xv6x609bsbdzg2f46lzpf5cpvciv6g4s-gparted-0.30.0.drv’ failed
```
