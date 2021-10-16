From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.ModuleBuild (a dependency of git) fails to cross-compile
Date: Sat, 16 Oct 2021 01:10:22 +0000
Message-ID: <66741.c944831760@nixpkgs.nixlore.dev>
In-Reply-To: <66741@nixpkgs.nixlore.dev>
References: <66741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66741#issuecomment-944831760
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also prevents `xdg-utils` to cross-compile. And thus `services.x11.xserver.enable = true` fails to cross-compile.
