From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMDGPU driver doesn't work on Pitcairn GPU. [6.topic: nixos]
Date: Thu, 11 Jun 2020 07:41:49 +0000
Message-ID: <31301.c642472015@nixpkgs.nixlore.dev>
In-Reply-To: <31301@nixpkgs.nixlore.dev>
References: <31301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31301#issuecomment-642472015
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't be a problem anymore. GCN1 GPUs like R9 280 still rely on "radeon", but anything upwards like R9 285 or 270 works fine with "amdgpu" in "services.xserver.videoDrivers". I had R9 280 for quite a while and now switched to rx 570, so it works here without problem. Firmware is needed, but adding anything to initrd isn't.
