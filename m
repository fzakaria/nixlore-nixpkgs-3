From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkmanager: 1.12.2 -> 1.14.4
Date: Wed, 28 Nov 2018 06:35:39 +0000
Message-ID: <51122.c442336346@nixpkgs.nixlore.dev>
In-Reply-To: <51122@nixpkgs.nixlore.dev>
References: <51122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51122#issuecomment-442336346
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill The following patch is not applying on my side

```nix
    (fetchurl {
      url = https://gitlab.freedesktop.org/NetworkManager/NetworkManager/commit/0a3755c1799d3a4dc1875d4c59c7c568a64c8456.patch;
      sha256 = "af1717f7c6fdd6dadb4082dd847f4bbc42cf1574833299f3e47024e785533f2e";
    })
```

```
applying patch /nix/store/a3vqyf8k23vq06k38lrw9v220zq50xrf-0a3755c1799d3a4dc1875d4c59c7c568a64c8456.patch
patching file libnm-core/nm-version.h
Hunk #1 FAILED at 161.
1 out of 1 hunk FAILED -- saving rejects to file libnm-core/nm-version.h.rej
builder for '/nix/store/dyqf1m89rk1gh3g7dsqrzj8n3i9xal80-network-manager-1.14.4.drv' failed with exit code 1
e
```
