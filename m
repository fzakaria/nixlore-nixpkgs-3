From: "Epitrochoid" <Epitrochoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enhancement: Add HiDPI support to gohufont
Date: Fri, 16 Feb 2018 03:48:35 +0000
Message-ID: <35003.c366137325@nixpkgs.nixlore.dev>
In-Reply-To: <35003@nixpkgs.nixlore.dev>
References: <35003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35003#issuecomment-366137325
X-GitHub-Login: Epitrochoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of my current NixOS installations now are headless so I don't have a great way of updating and testing this. Updating this should be fairly straightforward though as it is an incredibly simple package. The file `pkgs/data/fonts/gohufont/default.nix` just needs to be updated with the variable `url` pointing to the package location and `sha256` as the sha256 hash of the file the url points to.
