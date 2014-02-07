From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Upgrade bumblebee
Date: Fri, 07 Feb 2014 11:32:55 +0000
Message-ID: <1661.c34428593@nixpkgs.nixlore.dev>
In-Reply-To: <1661@nixpkgs.nixlore.dev>
References: <1661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1661#issuecomment-34428593
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that we have a configuration option called `hardware.nvidiaOptimus.disable`, defined in `nixos/modules/services/hardware/nvidia-optimus.nix` (https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/hardware/nvidia-optimus.nix).

Should these modules be merged?
