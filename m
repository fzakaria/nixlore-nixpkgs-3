From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.virtualboxGuestAdditions: apply mp-r0drv-linux.c patch
Date: Thu, 26 Sep 2019 15:38:38 +0000
Message-ID: <69500.c535562557@nixpkgs.nixlore.dev>
In-Reply-To: <69500@nixpkgs.nixlore.dev>
References: <69500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69500#issuecomment-535562557
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit from #69323 as it hasn't been built into unstable channel yet. Since my system is pointed at that channel I figured it would isolate these changes without introducing anything from head of master since it seems there are a lot of tests failing on hydra right now.
