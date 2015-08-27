From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't conflate dependencies in `setup.sh`
Date: Thu, 27 Aug 2015 08:50:54 +0000
Message-ID: <4855.c135343999@nixpkgs.nixlore.dev>
In-Reply-To: <4855@nixpkgs.nixlore.dev>
References: <4855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4855#issuecomment-135343999
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, `pkgs.bison` will be already the nativeDrv @dezgeg , `pkgs.bison = getNativeDrv (callPackage ...)`. So we probably don't even need the nix-support thing, but it would be useful to have the information in nix-support still.
