From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "shellFor: Don't suck in src to compare to deps. [Fixes #51079]"
Date: Sun, 17 Feb 2019 07:35:29 +0000
Message-ID: <55822.c464425458@nixpkgs.nixlore.dev>
In-Reply-To: <55822@nixpkgs.nixlore.dev>
References: <55822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55822#issuecomment-464425458
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For testing you can always run `nix build -f pkgs/top-level/release.nix tarball`.  Beware that some phases eat something like 12 GB RAM.
