From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dejavu-fonts: 2.35 -> 2.37, simplify build process
Date: Mon, 29 Aug 2016 20:20:50 +0000
Message-ID: <17523.c243243186@nixpkgs.nixlore.dev>
In-Reply-To: <17523@nixpkgs.nixlore.dev>
References: <17523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17523#issuecomment-243243186
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the end, I think I'll manage to force the non-gui version of `fontforge` build without any fontconfig, thus cutting the cycle.
