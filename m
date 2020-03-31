From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: non-nixos: Could not initialize GLX, Aborted (core dumped)
Date: Tue, 31 Mar 2020 17:47:40 +0000
Message-ID: <82959.c606776475@nixpkgs.nixlore.dev>
In-Reply-To: <82959@nixpkgs.nixlore.dev>
References: <82959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82959#issuecomment-606776475
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobiasBora no need for issue on nixGL bug tracker, I think we can confirm that the issue comes from `zoom`.

I wonder if it may be a good idea to fix the nix derivation so `/bin/zoom-us` points to the working zoom file.
