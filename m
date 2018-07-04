From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The tarball job doesn't fit memory anymore
Date: Wed, 04 Jul 2018 14:26:56 +0000
Message-ID: <43015.c402494661@nixpkgs.nixlore.dev>
In-Reply-To: <43015@nixpkgs.nixlore.dev>
References: <43015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43015#issuecomment-402494661
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any better ideas than https://github.com/NixOS/nixpkgs/pull/43021 ?  I've occasionally seen the error message for Hydra's jobset evaluations, so I'd hope this would get rid of those as well.  (On master/unstable; I probably wouldn't backport this change, but this seems always worse on newer nixpkgs.)
