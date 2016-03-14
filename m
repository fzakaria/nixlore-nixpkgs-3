From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xrandrHeads could use an option to designate primary monitor
Date: Mon, 14 Mar 2016 07:27:33 +0000
Message-ID: <7463.c196180707@nixpkgs.nixlore.dev>
In-Reply-To: <7463@nixpkgs.nixlore.dev>
References: <7463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7463#issuecomment-196180707
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to add an option like`services.xserver.xrandrPrimaryHead = "DP-0";`. It will search the `xrandrHeads` list for a corresponding name, and that monitor section will be the one that is given `Option "Primary" "true"`.
