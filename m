From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot create glib schema
Date: Mon, 19 Jun 2017 05:36:54 +0000
Message-ID: <26702.c309343087@nixpkgs.nixlore.dev>
In-Reply-To: <26702@nixpkgs.nixlore.dev>
References: <26702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26702#issuecomment-309343087
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC the schemas are moved automatically in some of the later phases; we use a different path than the standard one to avoid file collisions when installing by `nix-env`.
