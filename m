From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgcc_s is from bootstrap tools??
Date: Mon, 27 Aug 2018 21:21:19 +0000
Message-ID: <36947.c416372860@nixpkgs.nixlore.dev>
In-Reply-To: <36947@nixpkgs.nixlore.dev>
References: <36947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36947#issuecomment-416372860
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I tested stdenv and some other builds on the rebased branch: x86_64, i686, and aarch64 (via the community machine).  I confirm that i686 problem doesn't appear anymore.

@edolstra: can you upload the tarballs?  I don't know who else has credentials for this.  Paths to Hydra builds are linked [in that commit](https://github.com/dezgeg/nixpkgs/commit/d9dd94ab7).  I suppose it might be enough to update i686 to work around the worst part, but it's probably better to keep them all in sync.
