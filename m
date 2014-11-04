From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "fingersMap" option to Synaptics
Date: Tue, 04 Nov 2014 02:53:49 +0000
Message-ID: <4746.c61586483@nixpkgs.nixlore.dev>
In-Reply-To: <4746@nixpkgs.nixlore.dev>
References: <4746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4746#issuecomment-61586483
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worked around with:

``` nix
services.xserver.synaptics.fingersMap = [ 0 0 0 ];
```
