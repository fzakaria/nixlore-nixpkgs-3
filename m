From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxPackages_7_4.nvidiaPackages.legacy_580.mod
Date: Sat, 26 Dec 2026 15:44:30 +0000
Message-ID: <607411.c8096898075@nixpkgs.nixlore.dev>
In-Reply-To: <607411@nixpkgs.nixlore.dev>
References: <607411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607411#issuecomment-8096898075
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like nvidia has an official compat branch, but that only fixes the open version of the driver. Is there a specific reason why you're using the closed-source version? @thetayloredman 

See https://github.com/NVIDIA/open-gpu-kernel-modules/commits/580-linux-compat/
