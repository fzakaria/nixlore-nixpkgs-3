From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad: 5.1.2 -> 5.1.4
Date: Sat, 12 Oct 2019 22:10:54 +0000
Message-ID: <69584.rc334255050@nixpkgs.nixlore.dev>
In-Reply-To: <69584@nixpkgs.nixlore.dev>
References: <69584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69584#discussion_r334255050
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/kicad-ngspice.patch b/pkgs/applications/science/electronics/kicad/kicad-ngspice.patch
> @@ -0,0 +1,24 @@
> +diff --git a/eeschema/sim/ngspice.cpp b/eeschema/sim/ngspice.cpp

Where did you get this patch? Is it possible to download it using `fetchpatch`?
