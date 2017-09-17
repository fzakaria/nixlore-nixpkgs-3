From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmd & ldc: Fix bootstrap dmd to build with sandboxing of nixUnstable and fix dmd to build on Darwin; Disable check phases of dmd and ldc because of sandboxing problem
Date: Sun, 17 Sep 2017 09:20:57 +0000
Message-ID: <29469.c330031561@nixpkgs.nixlore.dev>
In-Reply-To: <29469@nixpkgs.nixlore.dev>
References: <29469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29469#issuecomment-330031561
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See [the manual](https://nixos.org/nix/manual/#fixed-output-drvs).  The primary intended use is for downloaders, e.g. `fetchurl`, but nix does most things in a general way...
