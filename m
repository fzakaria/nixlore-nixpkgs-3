From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should xorg.libXrender depend on xorg.renderproto?
Date: Thu, 27 Oct 2016 20:16:59 +0000
Message-ID: <19909.c256756664@nixpkgs.nixlore.dev>
In-Reply-To: <19909@nixpkgs.nixlore.dev>
References: <19909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19909#issuecomment-256756664
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do have quite some propagation added to xorg packages; see https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/x11/xorg/overrides.nix This missing dependency is relatively easy to fix; I staged 4fee7fc.
