From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad: 5.1.2 -> 5.1.4
Date: Sat, 12 Oct 2019 21:37:25 +0000
Message-ID: <69584.c541363513@nixpkgs.nixlore.dev>
In-Reply-To: <69584@nixpkgs.nixlore.dev>
References: <69584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69584#issuecomment-541363513
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the last commit I've successfully run a very basic simulation, so the ngspice simulation is now working.
Thanks to @SnVIZQ for the patch.
The only remaining issue is the aarch64 build. I'll make a quick test if the old version had a successful build.
@GrahamcOfBorg build kicad
