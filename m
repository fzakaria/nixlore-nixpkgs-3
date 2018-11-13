From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-shell -p pythonPackages.gdal` does not load gdal
Date: Tue, 13 Nov 2018 17:58:48 +0000
Message-ID: <50287.c438373746@nixpkgs.nixlore.dev>
In-Reply-To: <50287@nixpkgs.nixlore.dev>
References: <50287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50287#issuecomment-438373746
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, it's because Python is not propagated. Note this is not a bug, just a behavior that some expect to work.
