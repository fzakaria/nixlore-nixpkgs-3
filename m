From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.libapreq2: add patch for CVE-2019-12412
Date: Sun, 20 Oct 2019 01:26:41 +0000
Message-ID: <70479.c544211368@nixpkgs.nixlore.dev>
In-Reply-To: <70479@nixpkgs.nixlore.dev>
References: <70479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70479#issuecomment-544211368
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle I believe we do have the the c library packaged right inside the `perl` package... see `${pkgs.perlPackages.libapreq2}/modules/mod_apreq2.so` and the `installPhase` phase of the `perl` pacakge.
