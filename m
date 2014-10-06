From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gzip and others implicitly rely on xz utility, which is inconsistent with the manual's description of the stdenv
Date: Mon, 06 Oct 2014 15:27:11 +0000
Message-ID: <4393.c58034349@nixpkgs.nixlore.dev>
In-Reply-To: <4393@nixpkgs.nixlore.dev>
References: <4393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4393#issuecomment-58034349
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `xz` was in the _final_ stdenv for years, as upstreams tend to use it to compress releases. Recently it may have changed where it is needed/used during stdenv bootstrapping.

BTW, note that the staging branch is often ahead of master in stdenv changes.
