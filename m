From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.ova build fails on Hydra
Date: Sat, 17 Jun 2017 09:10:06 +0000
Message-ID: <25901.c309203548@nixpkgs.nixlore.dev>
In-Reply-To: <25901@nixpkgs.nixlore.dev>
References: <25901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25901#issuecomment-309203548
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I didn't realize this isn't reproducible with the latest *stable* nix.  It still builds in `/tmp` and not `/build`, according to log from ova, and it just succeeds as it is. 
EDIT: I wonder why that is, as that change seems to generate more secure binaries when that daemon is used to build them.
