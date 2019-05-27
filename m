From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prusa-slicer: renamed from slic3r-prusa3d and updated 1.41.3 -> 2.0.0
Date: Mon, 27 May 2019 10:23:37 +0000
Message-ID: <55475.c496164092@nixpkgs.nixlore.dev>
In-Reply-To: <55475@nixpkgs.nixlore.dev>
References: <55475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55475#issuecomment-496164092
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested yesterday with `nix-env -iA prusa-slicer -f https://github.com/Moredread/nixpkgs/archive/slic3r.tar.gz`
Everything expect add instance worked. 
To get custom profiles from the older version, you need to use *Export config bundle* from slic3r-pe and imported it to prusa-slicer
