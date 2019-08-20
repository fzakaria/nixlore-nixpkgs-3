From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin bug on Hydra
Date: Tue, 20 Aug 2019 06:15:53 +0000
Message-ID: <66811.c522869923@nixpkgs.nixlore.dev>
In-Reply-To: <66811@nixpkgs.nixlore.dev>
References: <66811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66811#issuecomment-522869923
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how, but Hydra eventually did succeed with that particular build, and it's already caught up rebuilds of everything but `haskellPackages` (ghc always takes veeery long to build).
