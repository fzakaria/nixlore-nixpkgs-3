From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS manual should always use correct NixOS version
Date: Sun, 24 Apr 2016 18:16:19 +0000
Message-ID: <14946.c214013250@nixpkgs.nixlore.dev>
In-Reply-To: <14946@nixpkgs.nixlore.dev>
References: <14946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14946#issuecomment-214013250
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has version and hash in the (sub-)title... and to be honest I personally don't much like that dependency, as whenever I add a commit locally, the manual gets rebuilt and in consequence also e.g. whole system path (huge forest of symlinks). It seems a waste.
