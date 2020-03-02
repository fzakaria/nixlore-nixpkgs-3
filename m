From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_5.compiler-rt: fix for glibc bump using upstream fix
Date: Mon, 02 Mar 2020 14:44:50 +0000
Message-ID: <80124.c593436612@nixpkgs.nixlore.dev>
In-Reply-To: <80124@nixpkgs.nixlore.dev>
References: <80124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80124#issuecomment-593436612
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think both can be applied.  If both the conditions hold, they're just wrong... one stdenv can't use both libc implementations "at once".
