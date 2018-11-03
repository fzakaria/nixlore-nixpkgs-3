From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidiaLegacy390 Needed
Date: Sat, 03 Nov 2018 19:00:23 +0000
Message-ID: <49679.c435612646@nixpkgs.nixlore.dev>
In-Reply-To: <49679@nixpkgs.nixlore.dev>
References: <49679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49679#issuecomment-435612646
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/49703 you should be able to set
```
hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.stable_390;
```
