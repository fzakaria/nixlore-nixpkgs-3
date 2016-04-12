From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unexpected binary substitution of a leaf package with binary caches disabled
Date: Tue, 12 Apr 2016 15:47:13 +0000
Message-ID: <14201.c208971408@nixpkgs.nixlore.dev>
In-Reply-To: <14201@nixpkgs.nixlore.dev>
References: <14201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14201#issuecomment-208971408
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling should be easiest by `nix.binaryCaches = lib.mkForce [ ];`.
