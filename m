From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox VMs unable to open Pulseaudio device
Date: Thu, 23 Mar 2017 23:48:13 +0000
Message-ID: <24259.c288894112@nixpkgs.nixlore.dev>
In-Reply-To: <24259@nixpkgs.nixlore.dev>
References: <24259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24259#issuecomment-288894112
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevertheless:
```
nix-store --query --references /nix/store/c6fl86dss384rrppcv3rn5rnq6kf86nr-virtualbox-5.1.14 | grep pulse
/nix/store/z8xq71fmsdam7ffnrr7fvwawbih9pdvi-libpulseaudio-10.0
```
