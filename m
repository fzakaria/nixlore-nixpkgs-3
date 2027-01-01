From: "Jerryx0709" <Jerryx0709@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lycheeslicer: 7.6.6 -> 8.0.8
Date: Fri, 01 Jan 2027 11:11:21 +0000
Message-ID: <602754.rc5116193916@nixpkgs.nixlore.dev>
In-Reply-To: <602754.rc5088274618@nixpkgs.nixlore.dev>
References: <602754@nixpkgs.nixlore.dev> <602754.rc5088274618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602754#discussion_r5116193916
X-GitHub-Login: Jerryx0709
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/lycheeslicer/package.nix b/pkgs/by-name/ly/lycheeslicer/package.nix

Instead of using `appimageContents` we can use `finalAttrs.contents` which is already provided to us so we can delete the definition of `appimageContents` on L40
