From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.ModuleBuild (a dependency of git) fails to cross-compile
Date: Wed, 20 Jan 2021 02:06:38 +0000
Message-ID: <66741.c763277042@nixpkgs.nixlore.dev>
In-Reply-To: <66741@nixpkgs.nixlore.dev>
References: <66741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66741#issuecomment-763277042
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This now breaks cross-compiled NixOS because `perlPackages.XMLParser` transitively depends on `ModuleBuild` after https://github.com/NixOS/nixpkgs/commit/a0d34c753b85e8207510f0e4d9001906250973e4.
