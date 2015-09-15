From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pass platform specific find flags for executables (needed by darwin)
Date: Tue, 15 Sep 2015 16:45:48 +0000
Message-ID: <9667.c140459113@nixpkgs.nixlore.dev>
In-Reply-To: <9667@nixpkgs.nixlore.dev>
References: <9667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9667#issuecomment-140459113
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. IIRC the state is that `nix-shell` startup just uses whatever tools are currently on `$PATH`. That belongs into the nix repo, so maybe file an issue in there.
