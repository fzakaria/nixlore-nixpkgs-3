From: "massimo-zaniboni" <massimo-zaniboni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nix-shell" requires "bash" runtime dependency
Date: Sat, 29 Aug 2015 14:30:49 +0000
Message-ID: <9393.c135991759@nixpkgs.nixlore.dev>
In-Reply-To: <9393@nixpkgs.nixlore.dev>
References: <9393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9393#issuecomment-135991759
X-GitHub-Login: massimo-zaniboni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh nix-shell needs bash package for working correctly, so nix-shell can depend explicitly from bash package, or Nix can install bash package by default during initial installation, or the manual in the nix-shell section, should specify that installing bash package is mandatory.

I'm saying this, because I spent a lot of time trying nix-shell examples. There were no error messages, but only some strange behavior that puzzled me. It started working correctly only when I installed bash package.
