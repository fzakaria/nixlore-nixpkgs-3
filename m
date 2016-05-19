From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/xserver: Changed xrandrHeads to support corresponding monitor section configuration in Xorg
Date: Thu, 19 May 2016 07:13:17 +0000
Message-ID: <15353.c220245336@nixpkgs.nixlore.dev>
In-Reply-To: <15353@nixpkgs.nixlore.dev>
References: <15353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15353#issuecomment-220245336
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Yep, the thing is that @aszlig wants to have proper submodule support that is nested inside `either`. Currently this is not working, and options and documentation don't show up. So once that's done, this PR's implementation utilise it.
