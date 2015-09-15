From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages: Use callPackage where possible
Date: Tue, 15 Sep 2015 06:56:16 +0000
Message-ID: <9869.c140298707@nixpkgs.nixlore.dev>
In-Reply-To: <9869@nixpkgs.nixlore.dev>
References: <9869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9869#issuecomment-140298707
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In xorg, why did you use callPackagesWith pkgs instead of callPackages?

Oh, there's infinite recursion otherwise. I wonder why...
