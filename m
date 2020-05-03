From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-compat: 1.0.20200426 -> 1.0.20200429
Date: Sun, 03 May 2020 15:05:41 +0000
Message-ID: <86605.r404627737@nixpkgs.nixlore.dev>
In-Reply-To: <86605@nixpkgs.nixlore.dev>
References: <86605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86605#pullrequestreview-404627737
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Build is failing for me with the following error:

```
source> trying https://git.zx2c4.com/wireguard-linux-compat/snapshot/wireguard-linux-compat-1.0.20200429.tar.xz
source> % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source> Dload  Upload   Total   Spent    Left  Speed
source> 100  255k    0  255k    0     0   102k      0 --:--:--  0:00:02 --:--:--  102k
source> unpacking source archive /build/wireguard-linux-compat-1.0.20200429.tar.xz
hash mismatch in fixed-output derivation '/nix/store/7wrk2kiwim81w112qbpfinlan14wf3np-source':
  wanted: sha256:18ndamq7vnnznblgqh2y4v2j382vl3fb8nm7550ms69wqfa0l1f0
  got:    sha256:161srq06qa6ag2lycqz19mfms4ha2pmwn778jhvi96729rmivjkd
cannot build derivation '/nix/store/nimvm9w04ic8s4lsj9p6kdqbm7gz5n7d-wireguard-1.0.20200429.drv': 1 dependencies couldn't be built
[0 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/nimvm9w04ic8s4lsj9p6kdqbm7gz5n7d-wireguard-1.0.20200429.drv' failed
```
