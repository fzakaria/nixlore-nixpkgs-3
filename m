From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add Darwin devdisk commands and put them in unixtools
Date: Fri, 13 Apr 2018 14:27:26 +0000
Message-ID: <38880.c381152680@nixpkgs.nixlore.dev>
In-Reply-To: <38880@nixpkgs.nixlore.dev>
References: <38880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38880#issuecomment-381152680
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this (specifically 8287ba10fc7df5ae1cfcdd9057eb5e31f15a0824) broke something. `unixtools.utillinux` won't build on linux due to missing quota: https://hydra.nixos.org/build/72827257
