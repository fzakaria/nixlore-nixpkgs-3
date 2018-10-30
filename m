From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [18.09] Backport signal-desktop
Date: Tue, 30 Oct 2018 19:36:56 +0000
Message-ID: <49482.c434440166@nixpkgs.nixlore.dev>
In-Reply-To: <49482@nixpkgs.nixlore.dev>
References: <49482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49482#issuecomment-434440166
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49482&attempt_id=1b1bd77e-73a4-472d-ad1f-644d4e4880a1)

Attempted: signal-desktop

Partial log (click to expand)
```
trying https://updates.signal.org/desktop/apt/pool/main/s/signal-desktop/signal-desktop_1.17.2_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 68.8M  100 68.8M    0     0  15.6M      0  0:00:04  0:00:04 --:--:-- 15.6M
copying path '/nix/store/y1g7cvczk10q6bg9144xjrp9wkrn3l14-gtk+3-3.22.30' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/lfajnibl40y6kw1b1glcyn4hhvwg13vr-hook' from 'https://nix-cache.s3.amazonaws.com'...
building '/nix/store/74a5z4z73gq772sd4sbwg754ag5qq202-signal-desktop-1.17.2.drv'...
unpacking sources
installing
/nix/store/mpnlglim0jc54sda27h7d2mgai0ml2i7-signal-desktop-1.17.2
```
