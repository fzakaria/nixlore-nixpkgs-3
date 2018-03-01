From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infiniband-diags: init at 2.0.0
Date: Thu, 01 Mar 2018 19:29:48 +0000
Message-ID: <36152.c369703274@nixpkgs.nixlore.dev>
In-Reply-To: <36152@nixpkgs.nixlore.dev>
References: <36152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36152#issuecomment-369703274
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is ibsim, which can be partially used to simulate an IB fabric (https://github.com/markuskowa/nixpkgs/blob/ofed/pkgs/os-specific/linux/ibsim/default.nix). 
That might help here. I started looking into IB integration but did not have time to work on it recently.
Having a NixOS test, which can test the IB utilities and fabric setup in a VM would be awesome (nixos/tests/rxe.nix is a small step in that direction).
