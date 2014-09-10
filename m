From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideDerivation returns a derivation without .override capability
Date: Wed, 10 Sep 2014 20:37:30 +0000
Message-ID: <4017.c55179038@nixpkgs.nixlore.dev>
In-Reply-To: <4017@nixpkgs.nixlore.dev>
References: <4017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4017#issuecomment-55179038
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not `pkgs.qemu.overrideDerivation (attrs: ... )`
