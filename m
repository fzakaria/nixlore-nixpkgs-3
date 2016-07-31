From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE5 test isn't enabled for nixpkgs-unstable
Date: Sun, 31 Jul 2016 08:31:01 +0000
Message-ID: <17393.c236417984@nixpkgs.nixlore.dev>
In-Reply-To: <17393@nixpkgs.nixlore.dev>
References: <17393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17393#issuecomment-236417984
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bug has been fixed in 3dea00d. I don't know whether a test exists that should catch this.

Edit: I guess you refer to this test https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/sddm-kde5.nix
