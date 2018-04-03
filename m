From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add user channels to the default nix path
Date: Tue, 03 Apr 2018 20:28:30 +0000
Message-ID: <38351.c378386868@nixpkgs.nixlore.dev>
In-Reply-To: <38351@nixpkgs.nixlore.dev>
References: <38351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38351#issuecomment-378386868
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm slightly scared of being very hasty with such changes.

@edolstra: can you confirm this wasn't some intentional design decision?  Apparently `nix-env` has `~/.nix-defexpr` used for this purpose, but `$NIX_PATH` feels a much better way (more uniform), so going this way seems good.  I hope we're not missing something.
