From: "bbenoist" <bbenoist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improve Qt4 and update QtCreator
Date: Tue, 04 Jun 2013 08:48:22 +0000
Message-ID: <579.c18896437@nixpkgs.nixlore.dev>
In-Reply-To: <579@nixpkgs.nixlore.dev>
References: <579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579#issuecomment-18896437
X-GitHub-Login: bbenoist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat 
Thanks for merging this.
I am also in favor of a modularization of Qt. This would allow us to clarify its usage by simply building a full package resulting in multiple outputs.
After a little searching, this seems to be doable with the current tools provided by Nix (partially thanks to multipleOutputs). All we need now is time to code ;-)
