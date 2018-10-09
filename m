From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-optimise: do not run in container
Date: Tue, 09 Oct 2018 14:15:05 +0000
Message-ID: <48098.c428208996@nixpkgs.nixlore.dev>
In-Reply-To: <48098@nixpkgs.nixlore.dev>
References: <48098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48098#issuecomment-428208996
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the manual:
> If set to true, Nix automatically detects files in the store that have identical contents, and replaces them with hard links to a single copy. This saves disk space. If set to false (the default), you can still run nix-store --optimise to get rid of duplicate files.

I am pretty sure the optimisation is done when creating a store path.
