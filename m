From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/build-vms.nix: respect path to access pkgs
Date: Tue, 24 May 2016 14:07:17 +0000
Message-ID: <15659.c221281895@nixpkgs.nixlore.dev>
In-Reply-To: <15659@nixpkgs.nixlore.dev>
References: <15659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15659#issuecomment-221281895
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`<nixpkgs>` might not be set, or it might point to a different version, leading to weird bugs (see e.g. cae5bfb991c2e0e22ab5923d968fc83d7450ff24, 0e2257966f030799334a8df5cdf94977c3513c28, 91fa55e70211b4d7630e0b4ecc8bd1dee68db9d7).
