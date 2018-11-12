From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-shell -p pythonPackages.gdal` does not load gdal
Date: Mon, 12 Nov 2018 23:09:09 +0000
Message-ID: <50287.c438062465@nixpkgs.nixlore.dev>
In-Reply-To: <50287@nixpkgs.nixlore.dev>
References: <50287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50287#issuecomment-438062465
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this due to no `propagatedBuildInputs`? I checked and I could reproduce.
