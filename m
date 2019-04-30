From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KiCAD 5 missing modules
Date: Tue, 30 Apr 2019 15:41:15 +0000
Message-ID: <49089.c488003341@nixpkgs.nixlore.dev>
In-Reply-To: <49089@nixpkgs.nixlore.dev>
References: <49089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49089#issuecomment-488003341
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly fixed by #57452.  Symbols and footprints are now included, and the variables point to the correct location.  We don't have the 3D models by default as they're five gigabytes, for that you need to use the `kicad-with-packages3d` derivation (which unfortunately means recompiling kicad for now).
