From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC: Optional dependency on llvm?
Date: Tue, 12 Feb 2013 19:47:08 +0000
Message-ID: <312.c13452348@nixpkgs.nixlore.dev>
In-Reply-To: <312@nixpkgs.nixlore.dev>
References: <312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312#issuecomment-13452348
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, IMO such runtime-only dependencies should only be included in the "wrapping phase". It can save much pointless rebuilding.
