From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.ModuleBuild (a dependency of git) fails to cross-compile
Date: Wed, 02 Feb 2022 22:43:16 +0000
Message-ID: <66741.c1028427350@nixpkgs.nixlore.dev>
In-Reply-To: <66741@nixpkgs.nixlore.dev>
References: <66741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66741#issuecomment-1028427350
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This once again breaks cross compiled NixOS because of https://github.com/NixOS/nixpkgs/pull/154809 pulling this in via `ConfigIniFiles`
