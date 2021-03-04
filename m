From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Thu, 04 Mar 2021 13:07:38 +0000
Message-ID: <85039.c790605221@nixpkgs.nixlore.dev>
In-Reply-To: <85039@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#issuecomment-790605221
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sudo modprobe edac_core` simply prints `modprobe: FATAL: Module edac_core not found in directory /run/current-system/kernel-modules/lib/modules/5.10.18`. `find /run/current-system/kernel-modules/lib/modules/5.10.18 -iname '*edac*'` returns no results.
Could this be caused by me using `linuxPackages_latest` as my kernel? Which kernel are you using?
