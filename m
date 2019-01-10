From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/70] [Staging] xorg: updates and cleanup
Date: Thu, 10 Jan 2019 18:05:54 +0000
Message-ID: <53127.c453195006@nixpkgs.nixlore.dev>
In-Reply-To: <53127@nixpkgs.nixlore.dev>
References: <53127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53127#issuecomment-453195006
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a few new failures, most likely due to this bump: 
- `xorg.xcursorthemes`
- `xorg.xf86videos3virge`
- `xorg.xf86videosavage`
- `xorg.xf86videosis`

https://hydra.nixos.org/eval/1499603?filter=xorg&compare=1499579&full=
