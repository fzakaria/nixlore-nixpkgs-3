From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gzip and others implicitly rely on xz utility, which is inconsistent with the manual's description of the stdenv
Date: Mon, 06 Oct 2014 22:08:35 +0000
Message-ID: <4393.c58107992@nixpkgs.nixlore.dev>
In-Reply-To: <4393@nixpkgs.nixlore.dev>
References: <4393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4393#issuecomment-58107992
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, manual did not change in this. Looking at master for now, https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/default.nix#L3, I think it should contain `gcc`, `shell`, and `initialPath` which is taken from https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/common-path.nix.
