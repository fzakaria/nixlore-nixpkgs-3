From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/xserver: Changed xrandrHeads to support corresponding monitor section configuration in Xorg
Date: Mon, 24 Apr 2017 09:46:54 +0000
Message-ID: <15353.c296598271@nixpkgs.nixlore.dev>
In-Reply-To: <15353@nixpkgs.nixlore.dev>
References: <15353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15353#issuecomment-296598271
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM but is there documentation on this new coercedTo and your usage of `apply`? The function passed into `coercedTo`, what is it exactly doing?
