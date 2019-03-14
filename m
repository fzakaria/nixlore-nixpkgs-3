From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad: fix #49089 by adding libraries files
Date: Thu, 14 Mar 2019 19:14:37 +0000
Message-ID: <57452.c473019205@nixpkgs.nixlore.dev>
In-Reply-To: <57452@nixpkgs.nixlore.dev>
References: <57452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57452#issuecomment-473019205
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hum, on second thought, it may be good to have a package with the 3D packages.
> It's useless to recompile KiCad just to add data libraries, but "necessary" with Nix for the binary to find them. Installing 3D packages is basically extracting the tarball. "Advanced" users can point KiCad (in preferences) to this package if they want it.

Oh wait, `kicad.packages3d` already does the job!
