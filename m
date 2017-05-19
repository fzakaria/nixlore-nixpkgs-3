From: "pschuprikov" <pschuprikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Corrupt fix-sweave-exit-code.patch at R
Date: Fri, 19 May 2017 12:45:03 +0000
Message-ID: <25572.c302692946@nixpkgs.nixlore.dev>
In-Reply-To: <25572@nixpkgs.nixlore.dev>
References: <25572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25572#issuecomment-302692946
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comparing [master](https://github.com/NixOS/nixpkgs/commits/master/pkgs/applications/science/math/R/default.nix) and [17.03](https://github.com/NixOS/nixpkgs/commits/release-17.03/pkgs/applications/science/math/R/default.nix) it seems that commit d16c38a260ef41ae648f994918f491437fb7c75c is missing from the latter. [Presumably](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=862283), the patch was intended for version 3.4.0. @peti, could you, please, check?
