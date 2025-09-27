From: "hensou" <hensou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intel i915: *ERROR* failed to enable link training
Date: Sat, 27 Sep 2025 09:29:14 +0000
Message-ID: <36392.c3341444594@nixpkgs.nixlore.dev>
In-Reply-To: <36392@nixpkgs.nixlore.dev>
References: <36392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36392#issuecomment-3341444594
X-GitHub-Login: hensou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I experienced the same issues with a monitor/hub/charge/switch after suspending or even switching to another device. 
I fixed it by adding `services.hardware.bolt.enable = true;` to my `/etc/nixos/configuration.nix`
