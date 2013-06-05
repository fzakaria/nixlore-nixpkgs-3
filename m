From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merging x-updates
Date: Wed, 05 Jun 2013 21:00:14 +0000
Message-ID: <490.c19008184@nixpkgs.nixlore.dev>
In-Reply-To: <490@nixpkgs.nixlore.dev>
References: <490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490#issuecomment-19008184
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Progress report:
- X has still made no release of three insecure libs, so I took their git versions and the released rest 619b024600.
- @iElectric noticed another bugfix python update, so that one was also pushed.
- Hydra will take some time to build this, but we can merge to master soon afterwards (IMO in a few days, unless some unexpected issue occurs).
- Together with it we will probably also merge https://github.com/NixOS/nixpkgs/branches/stdenv-fixes for some security stdenv fixes, so say if you know about any non-disruptive change that could be included (when we're rebuilding all anyway).
