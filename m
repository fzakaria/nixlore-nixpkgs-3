From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade Glibc to 2.19
Date: Fri, 07 Mar 2014 12:37:32 +0000
Message-ID: <1840.c37020310@nixpkgs.nixlore.dev>
In-Reply-To: <1840@nixpkgs.nixlore.dev>
References: <1840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1840#issuecomment-37020310
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about merging https://github.com/vcunat/nixpkgs/compare/NixOS:glibc-2.19...p%2Fstdenv now and leaving the other things for a later stdenv-changing iteration, as they are more complicated (preferably building it by Hydra together before merging). The linked proposed branch contains quite a lot changes anyway.
