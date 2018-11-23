From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.armv7l-hf-multiplatform.btrfs-progs fails to build
Date: Fri, 23 Nov 2018 02:42:59 +0000
Message-ID: <50925.c441146224@nixpkgs.nixlore.dev>
In-Reply-To: <50925@nixpkgs.nixlore.dev>
References: <50925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50925#issuecomment-441146224
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah no buildPackages is needed here - it needs to link against the cross built python.
